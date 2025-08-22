From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Fri, 22 Aug 2025 13:31:29 +0000
Message-ID: <435753.rc2293751021@nixpkgs.nixlore.dev>
In-Reply-To: <435753.patch.2b601fc98934@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev> <435753.patch.2b601fc98934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753#discussion_r2293751021
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -548,6 +548,7 @@ in
>        ];
>      })
>      ../../image/file-options.nix
> +    ./iso-image-ventoy-compat.nix

We couldn’t run a test for this on Hydra due to our `ventoy` package being blocked, but it’d be nice to have one in‐tree if we’re going to support this.
