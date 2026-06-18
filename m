From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i-dot-ming: fetch all fonts, fix update script, use installFonts
Date: Thu, 18 Jun 2026 02:41:21 +0000
Message-ID: <532775.rc3432648748@nixpkgs.nixlore.dev>
In-Reply-To: <532775.rc3432643222@nixpkgs.nixlore.dev>
References: <532775@nixpkgs.nixlore.dev> <532775.rc3432643222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532775#discussion_r3432648748
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i-/i-dot-ming/package.nix b/pkgs/by-name/i-/i-dot-ming/package.nix

that's why I use rootDir, which does sparse checkout for us. So it only downloads the one version folder.
