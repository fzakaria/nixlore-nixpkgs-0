From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forth-lsp: init at 0.4.1-unstable-2025-12-18
Date: Thu, 01 Jan 2026 00:26:45 +0000
Message-ID: <475744.rc2656004473@nixpkgs.nixlore.dev>
In-Reply-To: <475744@nixpkgs.nixlore.dev>
References: <475744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475744#discussion_r2656004473
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5815,6 +5815,8 @@ with pkgs;
>      python3.pkgs.callPackage ../development/tools/language-servers/fortran-language-server
>        { };
>  
> +  forth-lsp = callPackage ../development/tools/language-servers/forth-lsp { };

The by-name directory is preferred.
