From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reflection: init at 0.4
Date: Wed, 19 Aug 2026 10:48:16 +0000
Message-ID: <553858.rc3812281913@nixpkgs.nixlore.dev>
In-Reply-To: <553858.rc3811203810@nixpkgs.nixlore.dev>
References: <553858@nixpkgs.nixlore.dev> <553858.rc3811203810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553858#discussion_r3812281913
X-GitHub-Login: eljamm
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

> From what I understand packages don't need to have one, by default r-ryantm will try to update the packages.

Ok, I didn't know this, but apparently the bot will also [use repology and github releases in addition to `passthru.updateScript`](https://github.com/nix-community/nixpkgs-update/blob/81d3f757ac031acef73404fa752576229f1f22ae/doc/nixpkgs-maintainer-faq.md#no-new-version-information).

> Because there is a directive (comment) to disable auto updates for a package.

I believe this is a separate thing. There are some situations where you want to have an update script, but not want the bot to trigger a PR (we do that [for xanmod](https://github.com/NixOS/nixpkgs/blob/ffb3c9b700e759be2ef13237c9d8f953b32a1e46/pkgs/os-specific/linux/kernel/xanmod-kernels.nix#L29)).
