From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-artisan: init at 0-unstable-2025-12-08
Date: Mon, 13 Jul 2026 07:09:28 +0000
Message-ID: <526144.rc3568662401@nixpkgs.nixlore.dev>
In-Reply-To: <526144.rc3568446712@nixpkgs.nixlore.dev>
References: <526144@nixpkgs.nixlore.dev> <526144.rc3568446712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526144#discussion_r3568662401
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-artisan/package.nix b/pkgs/by-name/zs/zsh-artisan/package.nix

I fully agree that this is not currently documented or enforced consistently, and there does not seem to be a clear consensus across nixpkgs, yet.

Attribute ordering is not technically significant, but consistency still helps when reading and reviewing package expressions. **Reviewers often become accustomed to finding particular attributes in predictable places**. `meta`, for example, is conventionally placed at the end of the derivation.

These small conventions make files easier to scan and reduce friction during reviews, even when they do not affect the resulting package. That is why I suggested reordering the attributes here: not because the existing order is technically wrong, but to make the file more predictable for the next person who opens or reviews it.

I also agree that, if we consider this important enough to request from contributors, it would be better either to document the convention or enforce it automatically through tooling.
