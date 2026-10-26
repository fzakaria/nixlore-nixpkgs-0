From: "rub-br" <rub-br@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{bioutils,biocommons-seqrepo,hgvs,ga4gh,refgen-detector}: init
Date: Mon, 26 Oct 2026 11:39:50 +0000
Message-ID: <564215.c6415104659@nixpkgs.nixlore.dev>
In-Reply-To: <564215@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215#issuecomment-6415104659
X-GitHub-Login: rub-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000, thank you for the feedback it was very helpful. I was not aware `format = "setuptools"` was deprecated. I've changed them now and it also caught some build errors which was good.

Here's the nixpkgs-review result for the latest commit.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564215`
Commit: `dce99dc62f94a81ee5033879824b65bc2c925398`

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- python313Packages.biocommons-seqrepo
- python313Packages.bioutils
- python313Packages.ga4gh
- python313Packages.hgvs
- python313Packages.refgen-detector
- python314Packages.biocommons-seqrepo
- python314Packages.bioutils
- python314Packages.ga4gh
- python314Packages.hgvs
- python314Packages.refgen-detector
