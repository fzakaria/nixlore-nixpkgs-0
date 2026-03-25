From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Wed, 25 Mar 2026 17:28:56 +0000
Message-ID: <464258.r4008492135@nixpkgs.nixlore.dev>
In-Reply-To: <464258@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#pullrequestreview-4008492135
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/6c9a78c09ff4d6c21d0319114873508a6ec01655/pkgs#new-packages

Everything below observed/built/tested on `x86_64-linux`, after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/6c9a78c09ff4d6c21d0319114873508a6ec01655).

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] `meta.mainProgram` is set, if applicable.  (*not applicable here*)
- [x] build time only dependencies are declared in `nativeBuildInputs`  (*I think so...*)
- [x] source is fetched from an official or trusted location
- [x] source is fetched using the appropriate function
- [x] the motives for any special packaging choices are documented  (*none*)
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.  (*none*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] `nixpkgs-review` on `x86_64-linux` (see below)
- [x] CUPS produces printer data without reporting any error, after installing the ppd file with `hardware.ensurePrinters` (tested by printing into a file as I have no Rollo printer)
- [x] `pkgsCross.aarch64-multiplatform.rollo-printer` builds

##### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `61d7471506d0a76b6553a54edc85bf618f250a7a`

---
###### `x86_64-linux`

  :white_check_mark: 1 package built:

- rollo-printer

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
