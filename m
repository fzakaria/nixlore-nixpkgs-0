From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: Add ability to pass basicAuthPasswordFile
Date: Fri, 12 Sep 2025 06:01:07 +0000
Message-ID: <441886.rc2343075524@nixpkgs.nixlore.dev>
In-Reply-To: <441886.rc2342628932@nixpkgs.nixlore.dev>
References: <441886@nixpkgs.nixlore.dev> <441886.rc2342628932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441886#discussion_r2343075524
X-GitHub-Login: Shawn8901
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

Yeah make sense! :slightly_smiling_face:
