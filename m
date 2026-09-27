From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/misc/nixpkgs: add documentation for nixpkgs.config.allowUnfreePackages
Date: Sun, 27 Sep 2026 09:28:47 +0000
Message-ID: <485365.rc4114820235@nixpkgs.nixlore.dev>
In-Reply-To: <485365.rc2874922178@nixpkgs.nixlore.dev>
References: <485365@nixpkgs.nixlore.dev> <485365.rc2874922178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485365#discussion_r4114820235
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -89,24 +89,39 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> +
> +    ```nix
> +    {
> +      allowUnfreePackages = [
> +        "fence"
> +        "vscode"
> +      ];
> +      nixpkgs.config.allowUnfreePredicate = pkg: lib.hasPrefix "roon" (lib.getName pkg);

done
