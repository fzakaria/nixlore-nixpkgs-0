From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Mon, 20 Apr 2026 13:37:08 +0000
Message-ID: <499230.rc3111037015@nixpkgs.nixlore.dev>
In-Reply-To: <499230.rc3105925077@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.rc3105925077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3111037015
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pdudaemon.nix b/nixos/modules/services/hardware/pdudaemon.nix
> @@ -0,0 +1,144 @@
> [...]
> +        default = 16421;
> +        type = lib.types.port;
> +        description = "Port to bind to.";
> +      };
> +
> +      openFirewall = lib.mkOption {
> +        default = false;
> +        type = with lib.types; bool;

resolved in 4f4ce68167b3d77dcab345831d2d0ed6f4ca3c20
