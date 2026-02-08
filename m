From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lasuite-docs: admin improvements
Date: Sun, 08 Feb 2026 15:53:54 +0000
Message-ID: <482329.rc2779441483@nixpkgs.nixlore.dev>
In-Reply-To: <482329.rc2778355493@nixpkgs.nixlore.dev>
References: <482329@nixpkgs.nixlore.dev> <482329.rc2778355493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482329#discussion_r2779441483
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -409,6 +414,7 @@ in
>        wantedBy = [ "multi-user.target" ];
>  
>        preStart = ''
> +        ln -sf ${manage} lasuite-docs-manage

Can do.
