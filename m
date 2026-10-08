From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] cudaPackages: various component updates
Date: Thu, 08 Oct 2026 21:56:37 +0000
Message-ID: <570160.rc4224539940@nixpkgs.nixlore.dev>
In-Reply-To: <570160.patch.59a180fe56c8@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev> <570160.patch.59a180fe56c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160#discussion_r4224539940
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transformer-engine/default.nix b/pkgs/development/python-modules/transformer-engine/default.nix
> @@ -72,16 +73,23 @@ let
> [...]
> +      {
> +        "10.3" = "10.0";
> +        "10.7" = "10.0";
> +        "12.1" = "12.0";
> +      }
> +      .${cudaCapability} or cudaCapability
> +    ) cudaCapabilities
> +  );

ha. ha. ha.
