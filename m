From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: 6.0 -> 6.2; raylib-games: 2026-05-07 -> 0-unstable-2026-08-13
Date: Fri, 16 Oct 2026 16:05:16 +0000
Message-ID: <574886.c6219522933@nixpkgs.nixlore.dev>
In-Reply-To: <574886@nixpkgs.nixlore.dev>
References: <574886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574886#issuecomment-6219522933
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 5 packages failed to build:
> 
>     * python313Packages.raylib
> 
>     * python313Packages.raylib.dist
> 
>     * python314Packages.raylib
> 
>     * python314Packages.raylib.dist
> 
>     * raylib-games

```
$ hydra-check --arch aarch64-darwin python313Packages.raylib
Build Status for python313Packages.raylib.aarch64-darwin on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/python313Packages.raylib.aarch64-darwin
✖ (Failed)  python3.13-raylib-6.0.1.0  2026-10-15  https://hydra.nixos.org/build/349264203
✖ (Failed)  python3.13-raylib-6.0.1.0  2026-09-29  https://hydra.nixos.org/build/347221773
✖ (Failed)  python3.13-raylib-6.0.1.0  2026-09-14  https://hydra.nixos.org/build/345365152
✖ (Failed)  python3.13-raylib-6.0.1.0  2026-09-08  https://hydra.nixos.org/build/344979707
```

Already failing.
