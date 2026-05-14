From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resonarium: init at 0.0.11
Date: Thu, 14 May 2026 23:47:28 +0000
Message-ID: <520195.r4294255556@nixpkgs.nixlore.dev>
In-Reply-To: <520195@nixpkgs.nixlore.dev>
References: <520195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520195#pullrequestreview-4294255556
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [ ] package builds on ARCHITECTURE
- [ ] executables tested on ARCHITECTURE
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] `meta.mainProgram` is set, if applicable.
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched from an official or trusted location
- [x] source is fetched using the appropriate function
- [x] the motives for any special packaging choices are documented
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] <s>patches</s> substituteInPlace calls have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed (or rather )
- [x] patches that are remotely available are fetched rather than vendored

#### Possible improvements

--

#### Comments

commit signature is unverified according to github

Reviewed-by: quantenzitrone <quantenzitrone@users.noreply.github.com>
