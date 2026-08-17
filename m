From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: restart the service when the package or the config is changed
Date: Mon, 17 Aug 2026 23:19:38 +0000
Message-ID: <553738.rc3799490933@nixpkgs.nixlore.dev>
In-Reply-To: <553738.patch.1c0a33c98da5@nixpkgs.nixlore.dev>
References: <553738@nixpkgs.nixlore.dev> <553738.patch.1c0a33c98da5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553738#discussion_r3799490933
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

Oh, while you're also making this change here, can you add `configFile`?
