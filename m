From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages.services.default: init
Date: Wed, 02 Sep 2026 18:36:27 +0000
Message-ID: <554366.rc3917423626@nixpkgs.nixlore.dev>
In-Reply-To: <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
References: <554366@nixpkgs.nixlore.dev> <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554366#discussion_r3917423626
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/package.nix b/pkgs/by-name/gi/git-pages/package.nix
> @@ -4,34 +4,50 @@
> [...]
> +      owner = "git-pages";
> +      repo = "git-pages";
> +      rev = "017649481612cfe12b6127ac8cac3afdcd7ab796";
> +      hash = "sha256-QUtWbPQzyiRN1wSlekoly4H8cTKvUP/egLAc+mBQOk8=";
> +    })
> +    // {
> +      tag = "0.9.1-unstable-2026-08-27";
> +    };

This unstable bump is required for the `-expire-sites` feature.

I opened an issue upstream requesting a new release https://codeberg.org/git-pages/git-pages/issues/257.
