From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdbscan: 0.8.41 -> 0.8.44
Date: Tue, 06 Oct 2026 10:09:22 +0000
Message-ID: <526159.r5426837827@nixpkgs.nixlore.dev>
In-Reply-To: <526159@nixpkgs.nixlore.dev>
References: <526159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526159#pullrequestreview-5426837827
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Picked a random open PR to review: I try to review at least one PR for every one I open.)

## Commentary

~My build is ongoing, but – based on <https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-updates> – I think this can't be merged until and unless someone volunteers to maintain the package. I don't think I'm a sensible person to do that.~

**Edit**: Per #570838 my current understanding is that package updates _don't_ require a maintainer to be listed, in which case this is good to merge.

## [Package update review checklist](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-updates):

Checklist
- [x] Package versioning matches [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)
- [x] Package name meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [x] Maintainers notified *(no maintainers = no-op)*
- [x] Metadata meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
    - [x] Description (one sentence, no leading definite article, no package name, no terminal punctuation, factual) *slightly dubious, but I think expanding the package name acronym is worthwhile*
    - [x] License (set and matches upstream)
    - [x] Source provenance (set if not building from source)
    - [x] Main program (set if appropriate)
    - [ ] Maintainers set
- [x] Verify any changes to upstream source *N/A*
- [x] Non-trivial packaging decisions documented *N/A*
- [x] Patches upstreamed where possible *N/A*
- [x] Typo &c. check
- [x] Checked with [`npb`](https://github.com/samestep/npb)
- [x] Executables verified *N/A*

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · aa48d347080940b8a2b8d2f48228674e280a3514 → ad5020f54c7877ce0286fcfe443be04af4933b97

Expand this for a reproducible command.
```sh
npb --base aa48d347080940b8a2b8d2f48228674e280a3514 --head ad5020f54c7877ce0286fcfe443be04af4933b97 -s aarch64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ✅ · 2 packages
- `python313Packages.hdbscan`
- `python314Packages.hdbscan`

<small>[My Nixpkgs reviewing templates](https://gist.github.com/me-and/a936c8a1b6f515d0fa261383e8344538)</small>
