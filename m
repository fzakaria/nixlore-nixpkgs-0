From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ov-cli: init at 0.5.3
Date: Wed, 11 Nov 2026 12:42:34 +0000
Message-ID: <584587.r5858380171@nixpkgs.nixlore.dev>
In-Reply-To: <584587@nixpkgs.nixlore.dev>
References: <584587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584587#pullrequestreview-5858380171
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

(Picked a random open PR to review: I try to review at least one PR for every one I open.)

## Commentary

Very close to finished, but needs a few changes as below – mostly asking for more comments so future readers can understand the decisions you've made – plus a fix for the nixpkgs-vet problem identified by GitHub CI.

I haven't tried to run the binaries outside the build sandbox, but the build seems to work.

## Checklists

New package review checklist
Based on https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages

- [x] File paths match [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#file-naming-and-organisation)
- [x] Package versioning matches [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)
- [x] Package name meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming)
- [x] Commit text meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [x] Source is a [trusted mirror](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/mirrors.nix), official source or upstream-trusted source
- [x] Source uses an appropriate fetcher
- [x] Metadata meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
    - [x] Description (one sentence, no leading definite article, no package name, no terminal punctuation, factual)
    - [x] License (set and matches upstream)
    - [x] Source provenance (set if not building from source)
    - [x] Main program (set if appropriate)
    - [x] Maintainers set
- [ ] Non-trivial packaging decisions documented
    - *See code comments*
- [x] Patches upstreamed where possible
- [x] Typo &c. check
- [x] Checked with [`npb`](https://github.com/samestep/npb)
- [ ] Executables verified

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 4fe25e12eb9f4c744966dd3de5a05246cf098601 → b82e17d205de152bbf3fd641f1a907995e813e3c

Expand this for a reproducible command.
```sh
npb --base 4fe25e12eb9f4c744966dd3de5a05246cf098601 --head b82e17d205de152bbf3fd641f1a907995e813e3c -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 1 package
- `ov-cli`

<small>[My Nixpkgs reviewing templates](https://gist.github.com/me-and/a936c8a1b6f515d0fa261383e8344538)</small>
