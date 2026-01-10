From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/oauth2-proxy: require secrets be put in files
Date: Sat, 10 Jan 2026 05:04:36 +0000
Message-ID: <470783.rc2678327767@nixpkgs.nixlore.dev>
In-Reply-To: <470783.patch.0f7f3caa32a7@nixpkgs.nixlore.dev>
References: <470783@nixpkgs.nixlore.dev> <470783.patch.0f7f3caa32a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470783#discussion_r2678327767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2-proxy.nix b/nixos/modules/services/security/oauth2-proxy.nix
> @@ -181,6 +183,15 @@ in
>        '';
>      };
>  
> +    clientSecretFile = lib.mkOption {
> +      type = lib.types.nullOr lib.types.path;
> +      default = null;
> +      description = ''
> +        Alternative to `clientSecret`: path to a file containing the OAuth Client Secret.

```suggestion
        Alternative to `clientSecret` and `keyFile`: path to a file containing the OAuth Client Secret.
```
