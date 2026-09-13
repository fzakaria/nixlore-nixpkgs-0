From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynacat: init at 3.0.0
Date: Sun, 13 Sep 2026 06:00:26 +0000
Message-ID: <562771.r5189772587@nixpkgs.nixlore.dev>
In-Reply-To: <562771@nixpkgs.nixlore.dev>
References: <562771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562771#pullrequestreview-5189772587
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

welcome to nixpkgs!

reviewed points
- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`, `aarch64-linux`
- [x] executables tested on `x86_64-linux`
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set (from `buildGoModule`)
- [x] `meta.maintainers` is set
- [x] `meta.mainProgram` is set, if applicable.
- [ ] ~~build time only dependencies are declared in `nativeBuildInputs`~~
- [x] source is fetched from an official or trusted location
- [x] source is fetched using the appropriate function
- [ ] ~~the motives for any special packaging choices are documented~~
- [x] the list of `phases` is not overridden
- [ ] ~~when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.~~
- [ ] ~~patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~~
- [ ] ~~patches that are remotely available are fetched rather than vendored~~

Reviewed-by: sotormd <sotormd@users.noreply.github.com>
