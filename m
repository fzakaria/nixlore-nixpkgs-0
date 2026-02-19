From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-nocsd: create package and add mrbananaegg as maintainer
Date: Thu, 19 Feb 2026 15:50:20 +0000
Message-ID: <492094.r3826623225@nixpkgs.nixlore.dev>
In-Reply-To: <492094@nixpkgs.nixlore.dev>
References: <492094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492094#pullrequestreview-3826623225
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [ ] **package version fits guidelines**
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [ ] **`meta.description` is set and fits guidelines**
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [ ] ~~`meta.mainProgram` is set, if applicable.~~
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [ ] ~~patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~~
- [ ] ~~patches that are remotely available are fetched rather than vendored~~

##### Possible improvements

It seems like your commits don't quite fit the standard.  You should probably amend/rebase to something like this:
- maintainers: add mrbananaegg
  - Your PR title should also be changed to this
- gtk-nocsd: init at 0-unstable-2026-02-14
  - see my below comment regarding this version

Your third commit fixing the order of maintainers should be removed and, instead, the first commit where you add yourself should be amended.

It seems like upstream has a `Makefile`.  Any reason we're not using that?

Looks like upstream isn't using GTK3 explicitly anywhere.  Why do we have it in `buildInputs` explicitly?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492094`
Commit: `cfe7f6dd789d133e5fc845c72019b9fc61723a7a`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gtk-nocsd
