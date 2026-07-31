From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaru-theme: revert removal and remove gtk-engine-murrine dependency
Date: Fri, 31 Jul 2026 16:21:18 +0000
Message-ID: <547796.rc3691828996@nixpkgs.nixlore.dev>
In-Reply-To: <547796.patch.184408a04a87@nixpkgs.nixlore.dev>
References: <547796@nixpkgs.nixlore.dev> <547796.patch.184408a04a87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547796#discussion_r3691828996
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaru-theme/package.nix b/pkgs/by-name/ya/yaru-theme/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    license = with lib.licenses; [
> +      cc-by-sa-40
> +      gpl3Plus
> +      lgpl21Only
> +      lgpl3Only
> +    ];
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ moni ];

You should consider adding yourself as a maintainer to this package if it's something you're using and you're comfortable enough to send changes to upstream nixpkgs.
