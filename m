From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-workbench: move overrides to package.nix
Date: Thu, 05 Feb 2026 00:16:00 +0000
Message-ID: <485676.rc2766501660@nixpkgs.nixlore.dev>
In-Reply-To: <485676.rc2756604655@nixpkgs.nixlore.dev>
References: <485676@nixpkgs.nixlore.dev> <485676.rc2756604655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485676#discussion_r2766501660
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mysql-workbench/package.nix b/pkgs/by-name/my/mysql-workbench/package.nix
> @@ -20,7 +20,7 @@
>    python3Packages,
>  
>    cairo,
> -  mysql,
> +  mysql80,

Yeah, probably for this package it doesn't add any benefits, let's keep it in the `let` binding.
