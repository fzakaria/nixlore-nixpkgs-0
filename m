From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ipfs-desktop: init at 0.46.0
Date: Sat, 25 Oct 2025 08:34:38 +0000
Message-ID: <454096.rc2462666152@nixpkgs.nixlore.dev>
In-Reply-To: <454096.patch.5d83491e1caa@nixpkgs.nixlore.dev>
References: <454096@nixpkgs.nixlore.dev> <454096.patch.5d83491e1caa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454096#discussion_r2462666152
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipfs-desktop/default.nix b/pkgs/applications/networking/ipfs-desktop/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    nss
> +    pango
> +  ];
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +
> +  desktopItem = makeDesktopItem {

use copyDesktopItems
