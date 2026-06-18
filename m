From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sniffnet: install package when enabled
Date: Thu, 18 Jun 2026 03:58:41 +0000
Message-ID: <532814.rc3432897938@nixpkgs.nixlore.dev>
In-Reply-To: <532814.rc3432758301@nixpkgs.nixlore.dev>
References: <532814@nixpkgs.nixlore.dev> <532814.rc3432758301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532814#discussion_r3432897938
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sniffnet.nix b/nixos/modules/programs/sniffnet.nix
> @@ -17,6 +17,8 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.sniffnet ];
> +

Ok that makes it valid. I didn't consider it.

The desktop item has the correct `Exec` attribute (not the nix store path).
