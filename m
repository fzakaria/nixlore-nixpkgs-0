From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/jellyfin-rpc: init at 1.12.0
Date: Wed, 04 Nov 2026 03:54:35 +0000
Message-ID: <573095.rc4463389664@nixpkgs.nixlore.dev>
In-Reply-To: <573095.patch.ee8689b0fa4b@nixpkgs.nixlore.dev>
References: <573095@nixpkgs.nixlore.dev> <573095.patch.ee8689b0fa4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573095#discussion_r4463389664
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-rpc/package.nix b/pkgs/by-name/je/jellyfin-rpc/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +            libxcursor
> +            libxrandr
> +            libxi
> +            libxext
> +            libxrender
> +            libxcb
> +          ]
> +        }"

Why are we doing this regardless of platform? Mac builds are 100% broken from this
