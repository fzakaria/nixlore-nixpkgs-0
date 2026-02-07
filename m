From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Sat, 07 Feb 2026 08:00:50 +0000
Message-ID: <464258.r3766588343@nixpkgs.nixlore.dev>
In-Reply-To: <464258@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#pullrequestreview-3766588343
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

#### Review per https://github.com/NixOS/nixpkgs/tree/00c21e4c93d963c50d4c0c89bfa84ed6e0694df2/pkgs#new-packages

Everything below observed/built/tested after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/00c21e4c93d963c50d4c0c89bfa84ed6e0694df2).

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
- [x] build time only dependencies are declared in `nativeBuildInputs`  (*none*)
- [x] source is fetched from an official or trusted location
- [ ] source is fetched using the appropriate function  (*see comments*)
- [ ] the motives for any special packaging choices are documented  (*see comments*)
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.  (*none*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] CUPS produces printer data without reporting any error, after installing the ppd file with `hardware.ensurePrinters` (tested by printing into a file as I have no Rollo printer)

##### Possible improvements

*   Very minor nitpick: [`init` in the commit title should not be capitalized](https://github.com/NixOS/nixpkgs/tree/00c21e4c93d963c50d4c0c89bfa84ed6e0694df2/pkgs#commit-conventions).
