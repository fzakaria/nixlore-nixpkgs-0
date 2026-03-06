From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyauth: init at 5.0.1
Date: Fri, 06 Mar 2026 15:19:18 +0000
Message-ID: <476356.rc2896354834@nixpkgs.nixlore.dev>
In-Reply-To: <476356.patch.82f035f07779@nixpkgs.nixlore.dev>
References: <476356@nixpkgs.nixlore.dev> <476356.patch.82f035f07779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476356#discussion_r2896354834
X-GitHub-Login: SuperSandro2000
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

We usually default such options to on, to protect the end users privacy :)
