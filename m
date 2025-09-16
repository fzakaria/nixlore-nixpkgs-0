From: "gbogard" <gbogard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.qdrant: add options to override packages
Date: Tue, 16 Sep 2025 14:18:47 +0000
Message-ID: <443093.rc2352677298@nixpkgs.nixlore.dev>
In-Reply-To: <443093.rc2349429018@nixpkgs.nixlore.dev>
References: <443093@nixpkgs.nixlore.dev> <443093.rc2349429018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443093#discussion_r2352677298
X-GitHub-Login: gbogard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/qdrant.nix b/nixos/modules/services/search/qdrant.nix
> @@ -17,6 +17,26 @@ in
> [...]
> +        description = ''
> +          The package to use to serve the Web UI for Qdrant
> +        '';
> +
> +        type = lib.types.package;
> +        default = pkgs.qdrant-web-ui;
> +        defaultText = lib.literalExpression "pkgs.qdrant-web-ui";
> +      };

Great suggestion, thank you!
