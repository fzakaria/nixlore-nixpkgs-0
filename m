From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Thu, 22 Jan 2026 20:30:05 +0000
Message-ID: <482512.rc2718525762@nixpkgs.nixlore.dev>
In-Reply-To: <482512.rc2715093804@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.rc2715093804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2718525762
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -5,164 +5,430 @@
> [...]
>          NoNewPrivileges = true;
> -        LimitNPROC = 64;
> +        TasksMax = 64;
>          LimitNOFILE = 1048576;
>          PrivateTmp = true;
>          PrivateDevices = true;
>          ProtectHome = true;
>          ProtectSystem = "full";

Already ahead of you :)
