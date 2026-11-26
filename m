From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tl-expected: 1.1.0 -> 1.3.1
Date: Thu, 26 Nov 2026 14:57:52 +0000
Message-ID: <583830.r6076300477@nixpkgs.nixlore.dev>
In-Reply-To: <583830@nixpkgs.nixlore.dev>
References: <583830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583830#pullrequestreview-6076300477
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Picked a random open PR to review: I try to review at least one PR for every one I open.)

## Commentary

Rather than raise a new PR for the version bump, it'd have been better to check if there was an existing PR for it. #424608 and #521319 both have the same version bump. You could review one of those, and create PR just for adding yourself as a maintainer. If adding yourself as a maintainer gets merged first (and AIUI pull requests adopting orphaned packages tend to get merged pretty quickly), you'd be able to reopen and merge #424608 yourself [using the merge bot](https://github.com/NixOS/nixpkgs/blob/master/ci/README.md#using-the-merge-bot).

That said, this is the PR my random number generator picked, and – unlike the others – it does include adopting the package. Reducing the number of orphaned packages is A Good Thing™. Thank you!

Planning on merging as soon as my `npb` run has successfully completed.

## Checklists

Updated package review checklist
Based on https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-updates

- [x] Package versioning matches [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)
- [x] Package name meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [x] Commit text meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [x] Maintainers notified
- [x] Metadata meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
    - [x] Description (one sentence, no leading definite article, no package name, no terminal punctuation, factual)
    - [x] License (set and matches upstream)
    - [x] Source provenance (set if not building from source)
    - [x] Main program (set if appropriate)
    - [x] Maintainers set
- [x] Verify any changes to upstream source
- [x] Non-trivial packaging decisions documented
- [x] Patches upstreamed where possible
- [x] Typo &c. check
- [ ] Checked with [`npb`](https://github.com/samestep/npb)
- [x] Executables verified

<small>[My Nixpkgs reviewing templates](https://gist.github.com/me-and/a936c8a1b6f515d0fa261383e8344538)</small>
