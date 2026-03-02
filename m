From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/misc/nixpkgs: add documentation for nixpkgs.config.allowUnfreePackages
Date: Mon, 02 Mar 2026 16:41:52 +0000
Message-ID: <485365.rc2873459077@nixpkgs.nixlore.dev>
In-Reply-To: <485365.rc2868762720@nixpkgs.nixlore.dev>
References: <485365@nixpkgs.nixlore.dev> <485365.rc2868762720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485365#discussion_r2873459077
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -87,26 +87,31 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> +  {
> +    allowUnfreePackages = [ "fence" ];
> +    allowUnfreePredicate =
> +      pkg:
> +      builtins.elem (lib.getName pkg) [
> +        "roon-server"
> +        "vscode"
> +      ];

[x] done
