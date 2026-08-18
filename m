From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: restart the service when the package or the config is changed
Date: Tue, 18 Aug 2026 14:42:31 +0000
Message-ID: <553738.rc3805125283@nixpkgs.nixlore.dev>
In-Reply-To: <553738.rc3799490933@nixpkgs.nixlore.dev>
References: <553738@nixpkgs.nixlore.dev> <553738.rc3799490933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553738#discussion_r3805125283
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gamemode.nix b/nixos/modules/programs/gamemode.nix
> @@ -92,6 +92,8 @@ in
>            ]
>          );
>  
> +        restartTriggers = [ cfg.package ];

Good point, thank you! 💜
