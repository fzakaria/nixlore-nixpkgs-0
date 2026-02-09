From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cygwin-dll-link: improvements from testing on native cygwin
Date: Mon, 09 Feb 2026 23:02:51 +0000
Message-ID: <476301.c3874330572@nixpkgs.nixlore.dev>
In-Reply-To: <476301@nixpkgs.nixlore.dev>
References: <476301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476301#issuecomment-3874330572
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK right now my only real question is

```
cygwin-dll-link: move DLLs to $lib/bin by default

This allows us to remove LINK_DLL_FOLDERS and use HOST_PATH instead.
```

since PR https://github.com/NixOS/nixpkgs/issues/431820 my preference was for DLLs in `lib`, but with symlinks placing them next to `bin`, so we have less per-platform variation.

I guess no matter which we way go, now is a good time to decide that issue, at least as relates to Cygwin.
