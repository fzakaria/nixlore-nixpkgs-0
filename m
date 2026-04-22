From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Wed, 22 Apr 2026 16:03:12 +0000
Message-ID: <499230.rc3125294529@nixpkgs.nixlore.dev>
In-Reply-To: <499230.rc3125139827@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.rc3125139827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3125294529
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pdudaemon.nix b/nixos/modules/services/hardware/pdudaemon.nix
> @@ -0,0 +1,144 @@
> [...]
> +      emantor
> +    ];
> +  };
> +
> +  options = {
> +    services.pdudaemon = {
> +      enable = lib.mkEnableOption "PDUDaemon";
> +

resolved in 9508002438eb2b843baa092127df693b6d05b6a8
