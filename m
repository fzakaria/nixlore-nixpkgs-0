From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Wed, 11 Mar 2026 03:46:09 +0000
Message-ID: <478011.rc2915684625@nixpkgs.nixlore.dev>
In-Reply-To: <478011.rc2912536162@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.rc2912536162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2915684625
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,458 @@
> [...]
> +        with lib.types;
> +        attrsOf (
> +          nullOr (oneOf [
> +            path
> +            str
> +          ])
> +        );
> +      default = {

Done
