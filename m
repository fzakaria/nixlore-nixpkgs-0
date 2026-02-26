From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.27.1 -> 0.28.0
Date: Thu, 26 Feb 2026 07:23:34 +0000
Message-ID: <492298.c3964636152@nixpkgs.nixlore.dev>
In-Reply-To: <492298@nixpkgs.nixlore.dev>
References: <492298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492298#issuecomment-3964636152
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this PR builds on & includes another PR, it should prolly be a draft until the other one is sorted out & merged. This is just duplicating / splitting efforts, and I get confused whenever I get a new mail in my inbox about a leaf package that I definitely don't maintain…

#492252

---

```
2026-02-26T01:29:03.2879524Z edopro> Linking ygoprodll
2026-02-26T01:29:03.2911441Z edopro> g++ -o "../bin/x64/release/ygoprodll" ../obj/x64/Release/ygoprodll/CConfigMap.o [...]
```

vs

```
2026-02-26T01:26:55.9881441Z edopro> Linking ygoprodll
2026-02-26T01:26:55.9905850Z edopro> g++ -o "../bin/release/ygoprodll" ../obj/arm64/Release/ygoprodll/CConfigMap.o [...]
```

https://github.com/edo9300/edopro/blob/e5c0578aa504d0831dcbe29dbacd018f7b885b2c/premake5.lua#L283-L298

Looks like https://github.com/premake/premake-core/issues/2614, `fetchpatch` https://github.com/premake/premake-core/commit/d01097bb38da6855beeef7158b8b04ab1e63249b please.
