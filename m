From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slimevr-server: init
Date: Fri, 28 Nov 2025 21:12:26 +0000
Message-ID: <466042.rc2572520238@nixpkgs.nixlore.dev>
In-Reply-To: <466042.patch.d142f89e6772@nixpkgs.nixlore.dev>
References: <466042@nixpkgs.nixlore.dev> <466042.patch.d142f89e6772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466042#discussion_r2572520238
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/slimevr-server.nix b/nixos/modules/services/hardware/slimevr-server.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${cfg.ackage}/bin/slimevr-server run";

thx
