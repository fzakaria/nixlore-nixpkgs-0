From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mkDerivation: prepare for structuredAttrs
Date: Sun, 03 May 2026 10:35:51 +0000
Message-ID: <502579.rc3177978821@nixpkgs.nixlore.dev>
In-Reply-To: <502579.patch.91cc0e65e28e@nixpkgs.nixlore.dev>
References: <502579@nixpkgs.nixlore.dev> <502579.patch.91cc0e65e28e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502579#discussion_r3177978821
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -650,10 +674,18 @@ lib.fix (
> [...]
> +        "doc"
> +      ]
> +      ++ optionals enableSeparateBinOutput [
> +        "bin"
> +      ]
> +      ++ optionals enableSeparateIntermediatesOutput [
> +        "intermediates"
> +      ];

Same for `outputs`.
