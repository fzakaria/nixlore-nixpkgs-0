From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vellum: init at 0.6.0, nixos/vellum: init module
Date: Sat, 15 Aug 2026 02:23:53 +0000
Message-ID: <552415.rc3788250917@nixpkgs.nixlore.dev>
In-Reply-To: <552415.rc3788215036@nixpkgs.nixlore.dev>
References: <552415@nixpkgs.nixlore.dev> <552415.rc3788215036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552415#discussion_r3788250917
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vellum/package.nix b/pkgs/by-name/ve/vellum/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +      isc
> +      mit
> +    ];
> +    maintainers = with lib.maintainers; [ poz ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

changed it back to `lib.platforms.linux`, will leave it at that unless there's pushback
