From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] framework-control: init at 0.5.2
Date: Sun, 29 Mar 2026 09:30:27 +0000
Message-ID: <499988.rc3005943473@nixpkgs.nixlore.dev>
In-Reply-To: <499988.rc2991641248@nixpkgs.nixlore.dev>
References: <499988@nixpkgs.nixlore.dev> <499988.rc2991641248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499988#discussion_r3005943473
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/framework-control.nix b/nixos/modules/services/hardware/framework-control.nix
> @@ -0,0 +1,40 @@
> [...]
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = lib.getExe cfg.package;
> +        Restart = "on-failure";
> +        RestartSec = "5s";
> +        NoNewPrivileges = true;
> +        PrivateTmp = true;
> +      };

Why didn't you add more of the options?
