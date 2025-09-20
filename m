From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iroh-doctor: init at 0.101.0
Date: Sat, 20 Sep 2025 03:56:43 +0000
Message-ID: <443876.r3248180916@nixpkgs.nixlore.dev>
In-Reply-To: <443876@nixpkgs.nixlore.dev>
References: <443876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443876#pullrequestreview-3248180916
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [ ] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] `meta.mainProgram` is set, if applicable.
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched from an official or trusted location
- [x] source is fetched using the appropriate function
- [ ] **N/A** the motives for any special packaging choices are documented
- [x] the list of `phases` is not overridden
- [ ] **N/A** when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [ ] **N/A** patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] **N/A** patches that are remotely available are fetched rather than vendored

##### Possible improvements
- Set `meta.platforms`.

Reviewed-by: magicquark <magicquark@users.noreply.github.com>
