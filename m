From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t-lang: init at 0.3.1
Date: Fri, 30 Jan 2026 21:25:10 +0000
Message-ID: <484620.c3825826697@nixpkgs.nixlore.dev>
In-Reply-To: <484620@nixpkgs.nixlore.dev>
References: <484620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484620#issuecomment-3825826697
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484620`
Commit: `d3d224f9b494910e8da928313e3c02f46a45b20e`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- t-lang

---

### Reviewed points

  :white_check_mark: Correct: 27 | :grey_question: Not reviewed: 0 | :question: Compromise: 0 | :red_circle: Needs changes: 1
- [x] All package paths [fit the guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#file-naming-and-organisation) (e.g., `pkgs/by-name/so/some-package/package.nix` for top-level packages).
  - [x] Package name fits guidelines.
  - [x] Package version fits [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning).
  - [x] If possible, the package is built from source instead of fetching pre-built binaries.
    - It helps us do things like patch out (security) issues and support more architectures, besides others.
  - [x] The package sources are fetched using the appropriate functions (e.g., packages from GitHub should use `fetchFromGitHub`).
    - [x] The package sources use `mirror://` URLs when available.
    - [x] `tag` is used instead of `rev` for tag versions if possible.
    - [x] `hash` is used instead of `sha256` for hashes if possible.
  - [x] Build time only dependencies are declared in `nativeBuildInputs` or its equivalent in the used builder.
  - [x] The list of `phases` is not overridden.
  - [x] When a phase (like `installPhase`) is overridden, it starts with `runHook preInstall` and ends with `runHook postInstall`.
  - [x] Patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed.
  - [x] Patches that are remotely available are fetched rather than vendored.
  - [x] Package builds on x86_64-linux.
  - [x] Executables tested on x86_64-linux.
  - [ ] :red_circle: All the meta fields [fit the guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) and contain the correct information:
    - [x] [`meta.description`](https://nixos.org/manual/nixpkgs/unstable/#var-meta-description)  is set and fits guidelines.
	  - Description should not contain complete sentences and should consist of phrases that fill the blank in "is a/an/the ____" (starting with a capital letter).
    - [x] [meta.longDescription](https://nixos.org/manual/nixpkgs/unstable/#var-meta-longDescription) can be additionally set.
	  - Long description should form a full text of paragraphs, starting with a capital letter and ending with a dot, formatted as  [CommonMark](https://commonmark.org/) Markdown.
    - [x] [`meta.license`](https://nixos.org/manual/nixpkgs/unstable/#var-meta-license)  fits upstream licence.
    - [ ] :red_circle: [`meta.platforms`](https://nixos.org/manual/nixpkgs/unstable/#var-meta-platforms)  should be set (or the package will not get binary substitutes).
	  - List all platforms that the software *ought* to compile.
    - [x] [`meta.broken`](https://nixos.org/manual/nixpkgs/unstable/#var-meta-broken)  should list all platforms on which the compilation is currently broken.
    - [x] Maintainers in [`meta.maintainers`](https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers) must be set.
      - This can be the package submitter or a community member who accepts taking up maintainership of the package.
    - [x] [`meta.mainProgram`](https://nixos.org/manual/nixpkgs/unstable/#var-meta-mainProgram) must be set if a main executable exists.
    - [x] [`meta.sourceProvenance`](https://nixos.org/manual/nixpkgs/unstable/#var-meta-sourceProvenance) should be set when a package uses prebuilt binaries not built from source in the derivation.
  - [x] Whatever is needed is brought into scope instead of using top-level pkgs to make it easier to override.
  - [x] General `with lib;` is not used (it increases eval time).
  - [x] If possible, an update script is provided.
  - [x] If possible, tests are provided.
  - [x] The code contains no typos, and all typos have been reported.
  - The commit log is clean.
	- [x] Changing the maintainer's list in a separate commit before other commits.
    - [x] Only one commit `<package-name>: init at <version>` adding the new package.

### Comments

All looks to be well. Works as expected.
