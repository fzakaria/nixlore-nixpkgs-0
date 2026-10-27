From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omniroute: init at 3.8.53, add nixos module
Date: Tue, 27 Oct 2026 19:09:50 +0000
Message-ID: <548454.rc4393004267@nixpkgs.nixlore.dev>
In-Reply-To: <548454.patch.682096be7038@nixpkgs.nixlore.dev>
References: <548454@nixpkgs.nixlore.dev> <548454.patch.682096be7038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548454#discussion_r4393004267
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/omniroute.nix b/nixos/modules/services/web-apps/omniroute.nix
> @@ -0,0 +1,129 @@
> [...]
> +      description = ''
> +        Freeform attribute where all environment variables that Omniroute supports can be set.
> +        A full list is found at https://github.com/diegosouzapw/OmniRoute/blob/main/docs/reference/ENVIRONMENT.md
> +      '';
> +    };
> +
> +    extraEnvironmentFiles = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;

```suggestion
      type = lib.types.listOf lib.types.path;
```
