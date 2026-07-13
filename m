From: "FatBoyXPC" <FatBoyXPC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-artisan: init at 0-unstable-2025-12-08
Date: Mon, 13 Jul 2026 07:02:54 +0000
Message-ID: <526144.rc3568629603@nixpkgs.nixlore.dev>
In-Reply-To: <526144.rc3568446712@nixpkgs.nixlore.dev>
References: <526144@nixpkgs.nixlore.dev> <526144.rc3568446712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526144#discussion_r3568629603
X-GitHub-Login: FatBoyXPC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-artisan/package.nix b/pkgs/by-name/zs/zsh-artisan/package.nix

I am a bit surprised that matters here. This is very inconsistent in nixpkgs and when I built this package I had looked at various packages and tried to order these attrs similarly to various packages I looked at. Is this called out in the contributing docs and I missed it? This feels like the sort of thing that should be built into the treefmt rules this project already has.
