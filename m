From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deep-ep: add missing ninja build-system
Date: Thu, 11 Jun 2026 06:51:49 +0000
Message-ID: <530347.c4677953596@nixpkgs.nixlore.dev>
In-Reply-To: <530347@nixpkgs.nixlore.dev>
References: <530347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530347#issuecomment-4677953596
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmmm, `--pkgs=pkgsCuda --eval local` did not find it, must be a nixpkgs-review evaluator bug

No, it fails to evaluate with the default set of `cudaCapabilities`, it only works with a narrower, more recent selection.
