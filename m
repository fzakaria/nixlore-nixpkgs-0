From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: add package option
Date: Fri, 25 Jul 2025 13:47:12 +0000
Message-ID: <427455.rc2231132289@nixpkgs.nixlore.dev>
In-Reply-To: <427455.rc2223268757@nixpkgs.nixlore.dev>
References: <427455@nixpkgs.nixlore.dev> <427455.rc2223268757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427455#discussion_r2231132289
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -117,6 +114,10 @@ in
>          description = "Enable Mailman on this host. Requires an active MTA on the host (e.g. Postfix).";
>        };
>  
> +      packageSet = lib.mkPackageOption pkgs "mailmanPackages" { } // {
> +        type = lib.types.raw;

Right, but why shouldn't it be attrs?
