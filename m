From: "shaunren" <shaunren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyauth: init at 5.0.1
Date: Sat, 07 Mar 2026 17:16:17 +0000
Message-ID: <476356.rc2900093860@nixpkgs.nixlore.dev>
In-Reply-To: <476356.rc2896354834@nixpkgs.nixlore.dev>
References: <476356@nixpkgs.nixlore.dev> <476356.rc2896354834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476356#discussion_r2900093860
X-GitHub-Login: shaunren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tinyauth.nix b/nixos/modules/services/security/tinyauth.nix
> @@ -0,0 +1,246 @@
> [...]
> +
> +          DISABLE_ANALYTICS = mkOption {
> +            type = types.bool;
> +            description = ''
> +              Whether to disable anonymous version collection.
> +            '';
> +            default = false;
> +          };

Changed.
