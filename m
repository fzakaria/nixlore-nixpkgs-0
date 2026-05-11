From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] traccar: 6.15.2 -> 6.15.3
Date: Mon, 11 May 2026 11:14:29 +0000
Message-ID: <516776.rc3218418725@nixpkgs.nixlore.dev>
In-Reply-To: <516776.rc3210653805@nixpkgs.nixlore.dev>
References: <516776@nixpkgs.nixlore.dev> <516776.rc3210653805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516776#discussion_r3218418725
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/traccar.nix b/nixos/modules/services/monitoring/traccar.nix
> @@ -93,6 +109,8 @@ in
>          wantedBy = [ "multi-user.target" ];
>          wants = [ "network-online.target" ];
>  
> +        environment = lib.mkIf (cfg.environment != { }) cfg.environment;

Thanks, fixed.
