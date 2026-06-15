From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Mon, 15 Jun 2026 07:06:45 +0000
Message-ID: <531744.rc3411582596@nixpkgs.nixlore.dev>
In-Reply-To: <531744.patch.12b7e11d7b64@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev> <531744.patch.12b7e11d7b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#discussion_r3411582596
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      "aarch64-linux"
> +      "aarch64-windows"
> +      "i686-linux"
> +      "i686-windows"
> +      "x86_64-darwin"
> +      "x86_64-linux"
> +      "x86_64-windows"
> +    ];

Why not simply `lib.platforms.all` ath this point?
