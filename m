From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reflection: init at 0.4
Date: Wed, 19 Aug 2026 08:53:01 +0000
Message-ID: <553858.rc3811491747@nixpkgs.nixlore.dev>
In-Reply-To: <553858.rc3811203810@nixpkgs.nixlore.dev>
References: <553858@nixpkgs.nixlore.dev> <553858.rc3811203810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553858#discussion_r3811491747
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reflection/package.nix b/pkgs/by-name/re/reflection/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    gtksourceview5
> +    libadwaita
> +    libspelling
> +    openssl
> +    pango
> +    sqlite
> +  ];
> +

From what I understand packages don't need to have one, by default r-ryantm will try to update the packages.

Because there is a directive (comment) to disable auto updates for a package.
