From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: Add ability to pass basicAuthPasswordFile
Date: Fri, 12 Sep 2025 00:19:35 +0000
Message-ID: <441886.rc2342628932@nixpkgs.nixlore.dev>
In-Reply-To: <441886.patch.dcf2b9c0a0b9@nixpkgs.nixlore.dev>
References: <441886@nixpkgs.nixlore.dev> <441886.patch.dcf2b9c0a0b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441886#discussion_r2342628932
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
> @@ -73,6 +73,22 @@ in
> [...]
> +      description = ''
> +        Basic Auth username used to protect VictoriaMetrics instance by authorization
> +      '';
> +    };
> +
> +    basicAuthPasswordFile = lib.mkOption {
> +      default = null;
> +      type = lib.types.nullOr lib.types.str;

```suggestion
      type = lib.types.nullOr lib.types.path;
```
