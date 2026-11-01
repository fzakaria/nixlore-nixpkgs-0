From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold-unwrapped: fix mold-wrapper.so usage
Date: Sun, 01 Nov 2026 22:10:47 +0000
Message-ID: <581944.r5730508669@nixpkgs.nixlore.dev>
In-Reply-To: <581944@nixpkgs.nixlore.dev>
References: <581944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581944#pullrequestreview-5730508669
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixes `evcxr` for me. Thank you!

```
$ nix run github:NixOS/nixpkgs/pull/581944/merge#{evcxr,rustc,cargo}
Welcome to evcxr. For help, type :help
>> 1+2
3
```

Reviewed-by: trofi <trofi@users.noreply.github.com>
