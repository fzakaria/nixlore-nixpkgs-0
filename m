From: "FatBoyXPC" <FatBoyXPC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-artisan: init at 0-unstable-2025-12-08
Date: Mon, 13 Jul 2026 07:43:20 +0000
Message-ID: <526144.rc3568863122@nixpkgs.nixlore.dev>
In-Reply-To: <526144.rc3568446712@nixpkgs.nixlore.dev>
References: <526144@nixpkgs.nixlore.dev> <526144.rc3568446712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526144#discussion_r3568863122
X-GitHub-Login: FatBoyXPC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-artisan/package.nix b/pkgs/by-name/zs/zsh-artisan/package.nix

I completely agree that consistency matters, however, this particular ask _is not_ consistent. I do agree that meta is conveniently placed at the end of these files and I did follow that convention. Yes, reviewers get used to predictable things, but when it's "Reviewer A wants this order, Reviewer B wants that order" - that will make for a frustrating experience. For things that are consistent (meta), I completely agree on such an ask.

I find it quite frustrating that this PR is over a month old with 3 approvals (including the formatting team lead) and the thing holding it up is a personal preference. This is the kind of friction that doesn't feel valuable and seems exactly like the thing that [Unwritten style guides should be written - Empowering PR authors to push back](https://github.com/NixOS/nixpkgs/issues/387072) is about.
