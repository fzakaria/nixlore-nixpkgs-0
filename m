From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove aidalgol
Date: Sun, 12 Oct 2025 08:25:49 +0000
Message-ID: <448386.rc2423403618@nixpkgs.nixlore.dev>
In-Reply-To: <448386.rc2403748667@nixpkgs.nixlore.dev>
References: <448386@nixpkgs.nixlore.dev> <448386.rc2403748667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448386#discussion_r2423403618
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/pass-secret-service.nix b/nixos/modules/services/security/pass-secret-service.nix
> @@ -21,5 +21,5 @@ in
>      services.dbus.packages = [ cfg.package ];
>    };
>  
> -  meta.maintainers = with lib.maintainers; [ aidalgol ];
> +  meta.maintainers = with lib.maintainers; [ jluttine ];

ok
