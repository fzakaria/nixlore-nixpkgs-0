From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matterjs-server: init at 0.7.1, nixos/matterjs-server: init
Date: Tue, 26 May 2026 12:18:35 +0000
Message-ID: <524144.rc3303573135@nixpkgs.nixlore.dev>
In-Reply-To: <524144.patch.4c60b6fde1ca@nixpkgs.nixlore.dev>
References: <524144@nixpkgs.nixlore.dev> <524144.patch.4c60b6fde1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524144#discussion_r3303573135
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matterjs-server.nix b/nixos/modules/services/home-automation/matterjs-server.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +    package = lib.mkPackageOption pkgs "matterjs-server" { };
> +
> +    listenAddress = lib.mkOption {
> +      type = lib.types.str;
> +      default = "127.0.0.1";
> +      description = "IP address the WebSocket API binds to.";
> +    };

why are we not keeping upstream's default?
