From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Sat, 23 Aug 2025 07:28:59 +0000
Message-ID: <435753.rc2295426331@nixpkgs.nixlore.dev>
In-Reply-To: <435753.rc2293751021@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev> <435753.rc2293751021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753#discussion_r2295426331
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -548,6 +548,7 @@ in
>        ];
>      })
>      ../../image/file-options.nix
> +    ./iso-image-ventoy-compat.nix

Easy enough to add to the `boot.nix` test. Done
