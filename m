From: "PedroManse" <PedroManse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: settings with typed options
Date: Thu, 24 Sep 2026 02:15:10 +0000
Message-ID: <469020.rc4089133430@nixpkgs.nixlore.dev>
In-Reply-To: <469020.rc3946690233@nixpkgs.nixlore.dev>
References: <469020@nixpkgs.nixlore.dev> <469020.rc3946690233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469020#discussion_r4089133430
X-GitHub-Login: PedroManse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -28,40 +24,54 @@ let
> [...]
>    '';
>  
> +  # Internal config values
>    defaultConfig = {
> +    path = "/run/current-system/sw/bin";
> +    service_name = "ly";
> +
> +    tty = 1;

Removed :+1:
