From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add rule for `pam_umask`
Date: Mon, 15 Dec 2025 12:17:48 +0000
Message-ID: <464322.rc2619172380@nixpkgs.nixlore.dev>
In-Reply-To: <464322.rc2619169200@nixpkgs.nixlore.dev>
References: <464322@nixpkgs.nixlore.dev> <464322.rc2619169200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464322#discussion_r2619172380
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2208,6 +2214,8 @@ in
>        };
>      };
>  
> +    security.pam.enableUMask = lib.mkEnableOption "umask PAM module";

(you can still have a global config and default the per-service config to the value of the global config)
