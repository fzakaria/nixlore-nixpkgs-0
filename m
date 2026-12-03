From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rage: 0.12.1 -> 0.13.0
Date: Thu, 03 Dec 2026 14:01:25 +0000
Message-ID: <596232.rc4785811071@nixpkgs.nixlore.dev>
In-Reply-To: <596232.patch.d307c6b02f65@nixpkgs.nixlore.dev>
References: <596232@nixpkgs.nixlore.dev> <596232.patch.d307c6b02f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596232#discussion_r4785811071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rage/package.nix b/pkgs/by-name/ra/rage/package.nix
> @@ -1,48 +1,56 @@
> [...]
> -    hash = "sha256-ZOY0cr0uO5ls3tj80PZqzbdjhcw9jKRJvHC60JaBOm0=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-WoMvIuZpDbkr8UWR09fIz0WPQAZxwHK2JxEd2OCCUqQ=";
>    };
>  
> -  cargoHash = "sha256-0PfePGkMOSbHemc8gWnQR7W4/R5EMuXBKaFntL6dSPI=";
> +  # https://github.com/str4d/rage/pull/666
> +  patches = [ ./skip-rage-mount-cli-tests.patch ];

We can now fetch that from the merged commit
