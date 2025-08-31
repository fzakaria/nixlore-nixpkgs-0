From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newdoc: init at 2.18.5
Date: Sun, 31 Aug 2025 01:56:11 +0000
Message-ID: <435757.r3171306236@nixpkgs.nixlore.dev>
In-Reply-To: <435757@nixpkgs.nixlore.dev>
References: <435757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435757#pullrequestreview-3171306236
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [ ] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] `meta.mainProgram` is set, if applicable.
- [x] source is fetched from an official or trusted location
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden

###### Non-Applicable points

- [ ] build time only dependencies are declared in `nativeBuildInputs`
- [ ] the motives for any special packaging choices are documented
- [ ] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

##### Possible improvements

- Set `meta.platforms`.

Reviewed-by: magicquark <magicquark@users.noreply.github.com>
