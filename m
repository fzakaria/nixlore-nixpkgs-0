From: "Cosipa" <Cosipa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokyonight-gtk-theme: init at 2025.10.23
Date: Thu, 27 Aug 2026 16:49:04 +0000
Message-ID: <549881.rc3873864871@nixpkgs.nixlore.dev>
In-Reply-To: <549881.patch.f408be23b2fe@nixpkgs.nixlore.dev>
References: <549881@nixpkgs.nixlore.dev> <549881.patch.f408be23b2fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549881#discussion_r3873864871
X-GitHub-Login: Cosipa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tokyonight-gtk-theme/package.nix b/pkgs/by-name/to/tokyonight-gtk-theme/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +      hash = "sha256-7H2n9wTaW8Db1RejWK071ITV1j5KIuzfql0Tx9WT6zM=";
> +    };
> +
> +    nativeBuildInputs = [
> +      gnome-shell
> +      sassc
> +    ];
> +    buildInputs = [ gnome-themes-extra ];

```suggestion
```
