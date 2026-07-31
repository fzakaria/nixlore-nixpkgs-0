From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaru-theme: revert removal and remove gtk-engine-murrine dependency
Date: Fri, 31 Jul 2026 16:22:45 +0000
Message-ID: <547796.rc3691837770@nixpkgs.nixlore.dev>
In-Reply-To: <547796.patch.184408a04a87@nixpkgs.nixlore.dev>
References: <547796@nixpkgs.nixlore.dev> <547796.patch.184408a04a87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547796#discussion_r3691837770
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaru-theme/package.nix b/pkgs/by-name/ya/yaru-theme/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    description = "Ubuntu community theme 'yaru' - default Ubuntu theme since 18.10";
> +    homepage = "https://github.com/ubuntu/yaru";
> +    license = with lib.licenses; [
> +      cc-by-sa-40
> +      gpl3Plus
> +      lgpl21Only
> +      lgpl3Only
> +    ];

Can we switch this to use the new compound license system? Also, it would be helpful to specify which licenses apply where, like so:

https://github.com/NixOS/nixpkgs/blob/11ed6f43e5c43c0600d68d7c241d0852a2625bb8/pkgs/by-name/co/cosmic-wallpapers/package.nix#L37-L48
