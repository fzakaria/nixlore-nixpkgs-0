From: "lwb-2021" <lwb-2021@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyline: init at 1.11.0
Date: Mon, 06 Jul 2026 11:13:53 +0000
Message-ID: <538842.rc3528390516@nixpkgs.nixlore.dev>
In-Reply-To: <538842.rc3528095593@nixpkgs.nixlore.dev>
References: <538842@nixpkgs.nixlore.dev> <538842.rc3528095593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538842#discussion_r3528390516
X-GitHub-Login: lwb-2021
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flyline/package.nix b/pkgs/by-name/fl/flyline/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      "ansi-to-tui-7.0.0" = "sha256-yjFMApRil913Z2omlMNeSjQPUD/uhxSq1Li16Rci1Xs=";
> +      "crossterm-0.29.0" = "sha256-6s8Hg49oqZxcNbPI2HqWbxlR0Qsmn/1l5eOWp3cAi44=";
> +      "flash-0.0.6" = "sha256-hWMyaP1dELpeiB5lVBUD9kzXg3zOVlSd1EbI3ynjqzw=";
> +      "flycomp-1.1.0" = "sha256-6RDHZxEjXcaKyd2GqPwXhzhKP4HPx63bWBgsW6H8YG0=";
> +      "ratatui-0.30.0-beta.0" = "sha256-G100nZTaeFeq1UrZ+hQK2aggWO3yyhmWkvzUSJUr0+g=";
> +      "skim-4.6.0" = "sha256-cUSiXwEWUDZccbl3sts2DG4ZNzYExD9ra/VESv2u+Zs=";
> +    };
> +  };

>As the documentation shows, using cargoHash is the recommended way. It however mentioned two kinds of situations where cargoLock should be used: 1. in a project itself 2. contains git hashes.

https://github.com/NixOS/nixpkgs/pull/327127#issuecomment-2227408598
