From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openlinkhub: init
Date: Fri, 03 Oct 2025 04:00:46 +0000
Message-ID: <447973.rc2400716756@nixpkgs.nixlore.dev>
In-Reply-To: <447973.patch.c03d52ef9950@nixpkgs.nixlore.dev>
References: <447973@nixpkgs.nixlore.dev> <447973.patch.c03d52ef9950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447973#discussion_r2400716756
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openlinkhub.nix b/nixos/modules/programs/openlinkhub.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +      serviceConfig = {
> +        User = "openlinkhub";
> +        Group = "openlinkhub";
> +        RestartSec = 5;
> +        StateDirectory = "OpenLinkHub";
> +        WorkingDirectory = "/var/lib/OpenLinkHub";
> +        ReadWritePaths = [ "/var/lib/OpenLinkHub" ];

Is there a reason this wouldn't be rw already from `StateDirectory`?
