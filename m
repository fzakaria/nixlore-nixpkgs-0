From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karedi: init at 1.8.0
Date: Tue, 06 Oct 2026 10:43:37 +0000
Message-ID: <513801.r5427074141@nixpkgs.nixlore.dev>
In-Reply-To: <513801@nixpkgs.nixlore.dev>
References: <513801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513801#pullrequestreview-5427074141
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

(Picked a random open PR to review: I try to review at least one PR for every one I open.)

## Commentary

~I've not yet finished a build & check of the executables; I'll try to come back and update this review once I've done that.~

I've a few specific nits with the changes, but I think everything should be very straightforward to fix.

**Edit**: I'm getting a hash mismatch when building the Maven dependencies package, which will need to be resolved before anyone can review the changes and before this PR can be merged.

## Checklists

New package review checklist
Based on https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages

- [x] File paths match [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#file-naming-and-organisation)
- [x] Package versioning matches [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)
- [x] Package name meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [x] Commit text meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [x] Source is a [trusted mirror](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/mirrors.nix), official source or upstream-trusted source
- [x] Source uses an appropriate fetcher
- [ ] Metadata meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
    - [x] Description (one sentence, no leading definite article, no package name, no terminal punctuation, factual)
    - [ ] License (set and matches upstream) *uses deprecated license attribute*
    - [x] Source provenance (set if not building from source)
    - [x] Main program (set if appropriate)
    - [x] Maintainers set
- [x] Non-trivial packaging decisions documented
- [x] Patches upstreamed where possible
- [x] Typo &c. check
- [x] Checked with [`npb`](https://github.com/samestep/npb) *Build failure*
- [ ] Binaries verified

New/updated maintainer checklist
Based on https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#reviewing-contributions

- [x] Any GPG keys validated
- [x] GitHub account name and ID match

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · aa48d347080940b8a2b8d2f48228674e280a3514 → 17bfba7de5e2135fb54bc0e585fe77085add70d9

Expand this for a reproducible command.
```sh
npb --base aa48d347080940b8a2b8d2f48228674e280a3514 --head 17bfba7de5e2135fb54bc0e585fe77085add70d9 -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → 🚫 · 1 package
- `karedi`

<small>[My Nixpkgs reviewing templates](https://gist.github.com/me-and/a936c8a1b6f515d0fa261383e8344538)</small>
