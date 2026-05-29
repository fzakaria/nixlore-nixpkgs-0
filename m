From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rhodium-libre, vt323, ostrich-sans, zilla-slab, drafting-mono: use installFonts hook
Date: Fri, 29 May 2026 11:25:53 +0000
Message-ID: <525524.r4389082218@nixpkgs.nixlore.dev>
In-Reply-To: <525524@nixpkgs.nixlore.dev>
References: <525524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525524#pullrequestreview-4389082218
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
❯ nix build github:Sandesh282/nixpkgs/10d910ebd89192db5cebf4d49f6cce3a6e22abcb#vt323
error: build of '/nix/store/jb46dx82yh34zhid7h1kkkwik6fndvfi-vt323-2.0.drv' on 'ssh-ng://hydra.serv.zentralwerk.org' failed: Cannot build '/nix/store/jb46dx82yh34zhid7h1kkkwik6fndvfi-vt323-2.0.drv'.
       Reason: builder failed with exit code 123.
       Output paths:
         /nix/store/82lzvj275ys15w3mxvij8xiw24d3giv4-vt323-2.0
       Last 12 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/9fvs7hw2dgy8hkylcqznrbfy1ld5sx6d-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > install: will not overwrite just-created '/nix/store/82lzvj275ys15w3mxvij8xiw24d3giv4-vt323-2.0/share/fonts/truetype/VT323-Regular.ttf' with './old/version-1.000/VT323-Regular.ttf'
       > install: will not overwrite just-created '/nix/store/82lzvj275ys15w3mxvij8xiw24d3giv4-vt323-2.0/share/fonts/truetype/VT323-Regular.ttf' with './fonts/ttf/VT323-Regular.ttf'
       For full logs, run:
         nix log /nix/store/jb46dx82yh34zhid7h1kkkwik6fndvfi-vt323-2.0.drv
error: Cannot build '/nix/store/jb46dx82yh34zhid7h1kkkwik6fndvfi-vt323-2.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/82lzvj275ys15w3mxvij8xiw24d3giv4-vt323-2.0
```
