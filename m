From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.beetcamp: init at 0.22.0
Date: Fri, 22 Aug 2025 04:17:13 +0000
Message-ID: <428185.rc2292648819@nixpkgs.nixlore.dev>
In-Reply-To: <428185.patch.2a1374786a4d@nixpkgs.nixlore.dev>
References: <428185@nixpkgs.nixlore.dev> <428185.patch.2a1374786a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428185#discussion_r2292648819
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rich-tables/default.nix b/pkgs/development/python-modules/rich-tables/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "rich_tables"
> +  ];
> +
> +  meta = {
> +    description = "Ready-made rich tables for various purposes";

blocking: missing mainProgram = "table" (or perhaps, if nobody will ever use it, disabling it in the package)
