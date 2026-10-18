From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bezel: init at 1.0.0
Date: Sun, 18 Oct 2026 11:52:38 +0000
Message-ID: <572577.r5562801085@nixpkgs.nixlore.dev>
In-Reply-To: <572577@nixpkgs.nixlore.dev>
References: <572577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572577#pullrequestreview-5562801085
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

(Picked a random open PR to review: I try to review at least one PR for every one I open.)

## Commentary

A few comments on the requested changes here.  I've not done a side-by-side comparison with #534821, so I have no particular opinions on which gets merged, but reviewing the packaging and the module addition separately seems easier to me!

I've also not checked things build correctly; I expect that's a trivial check, but by tiny build farm is currently busy and I think there are other blocking changes before this can be merged.

## Checklists

New package review checklist
Based on https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages

- [x] File paths match [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#file-naming-and-organisation)
- [x] Package versioning matches [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)
- [x] Package name meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [x] Commit text meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [x] Source is a [trusted mirror](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/mirrors.nix), official source or upstream-trusted source
- [x] Source uses an appropriate fetcher
- [x] Metadata meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
    - [x] Description (one sentence, no leading definite article, no package name, no terminal punctuation, factual)
    - [ ] License (set and matches upstream) *see code review*
    - [x] Source provenance (set if not building from source)
    - [x] Main program (set if appropriate)
    - [x] Maintainers set
- [x] Non-trivial packaging decisions documented
- [x] Patches upstreamed where possible
- [x] Typo &c. check
- [ ] Checked with [`npb`](https://github.com/samestep/npb)
- [ ] Executables verified

New/updated maintainer checklist
Based on https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#reviewing-contributions

- [x] Any GPG keys validated
- [x] GitHub account name and ID match *see code comments*

<small>[My Nixpkgs reviewing templates](https://gist.github.com/me-and/a936c8a1b6f515d0fa261383e8344538)</small>
