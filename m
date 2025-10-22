From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth: refresh
Date: Wed, 22 Oct 2025 10:16:54 +0000
Message-ID: <454358.rc2451472952@nixpkgs.nixlore.dev>
In-Reply-To: <454358.rc2450002531@nixpkgs.nixlore.dev>
References: <454358@nixpkgs.nixlore.dev> <454358.rc2450002531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454358#discussion_r2451472952
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -99,6 +111,8 @@ in
>  
>        enable = mkEnableOption "Plymouth boot splash screen";
>  
> +      package = mkPackageOption pkgs "plymouth" { };

i went with your first suggestion, looks good enough
