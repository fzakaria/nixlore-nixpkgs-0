From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sniffnet: install package when enabled
Date: Thu, 18 Jun 2026 03:52:33 +0000
Message-ID: <532814.rc3432870215@nixpkgs.nixlore.dev>
In-Reply-To: <532814.rc3432758301@nixpkgs.nixlore.dev>
References: <532814@nixpkgs.nixlore.dev> <532814.rc3432758301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532814#discussion_r3432870215
X-GitHub-Login: mio-aotearoa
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

the package has desktop items in addition to the main binary
