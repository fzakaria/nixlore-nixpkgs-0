From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Darwin "Broken" packages
Date: Wed, 02 Dec 2026 14:54:40 +0000
Message-ID: <580596.c7349349493@nixpkgs.nixlore.dev>
In-Reply-To: <580596@nixpkgs.nixlore.dev>
References: <580596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580596#issuecomment-7349349493
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status update, remaining 18 packages after the 8 PRs above:

- [ ] `csound` ([#578688](https://github.com/NixOS/nixpkgs/pull/578688), existing PR)
- [ ] `speedcrunch` ([#581667](https://github.com/NixOS/nixpkgs/pull/581667), existing PR)
- [ ] `mlton20210117Binary` ([#597349](https://github.com/NixOS/nixpkgs/pull/597349))
- [x] `python3Packages.pyhanko` ([#596078](https://github.com/NixOS/nixpkgs/pull/596078))
- [x] `maigret` ([#596078](https://github.com/NixOS/nixpkgs/pull/596078))
- [ ] `uppy-companion` ([#597341](https://github.com/NixOS/nixpkgs/pull/597341))
- [x] `yaegi` ([#596692](https://github.com/NixOS/nixpkgs/pull/596692))
- [ ] `ciftilib` ([#597342](https://github.com/NixOS/nixpkgs/pull/597342))
- [ ] `nix-serve` (kept broken: upstream [edolstra/nix-serve#57](https://github.com/edolstra/nix-serve/issues/57) unresolved, and `nix-perl-bindings` was removed in Nix >= 2.35)
- [ ] `schleuder` ([#597363](https://github.com/NixOS/nixpkgs/pull/597363), restrict `meta.platforms` to Linux)
- [ ] `homebridge-config-ui-x` (kept broken: `@homebridge/node-pty-prebuilt-multiarch@0.14.1` npm tarball omits `src/unix/` C++ sources, so offline sandbox build fails; version bump in [#596230](https://github.com/NixOS/nixpkgs/pull/596230))
- [ ] `slimevr-server` ([#597361](https://github.com/NixOS/nixpkgs/pull/597361))
- [ ] `powermanga` ([#596685](https://github.com/NixOS/nixpkgs/pull/596685))
- [ ] `freedroid` (kept broken: builds, but fails to render to the screen at runtime on Darwin)
- [ ] `passes` ([#596709](https://github.com/NixOS/nixpkgs/pull/596709))
- [ ] `luaPackages.luxio` ([#597362](https://github.com/NixOS/nixpkgs/pull/597362), restrict `meta.platforms` to Linux)
- [ ] `gwyddion` ([#597344](https://github.com/NixOS/nixpkgs/pull/597344))
- [ ] `mucommander` ([#597343](https://github.com/NixOS/nixpkgs/pull/597343))
