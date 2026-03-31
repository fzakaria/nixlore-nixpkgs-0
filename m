From: "ozturkkl" <ozturkkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] framework-control: init at 0.5.2
Date: Tue, 31 Mar 2026 18:27:09 +0000
Message-ID: <499988.rc3017597991@nixpkgs.nixlore.dev>
In-Reply-To: <499988.rc2991641248@nixpkgs.nixlore.dev>
References: <499988@nixpkgs.nixlore.dev> <499988.rc2991641248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499988#discussion_r3017597991
X-GitHub-Login: ozturkkl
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

Thank you both for reviewing and valuable insight. I'm sorry for responding late. Will look into the `DynamicUser` one on the weekend and report back.
