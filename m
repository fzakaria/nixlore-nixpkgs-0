From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litecli: adopt package, cleanup
Date: Fri, 01 May 2026 23:35:32 +0000
Message-ID: <515251.rc3175593577@nixpkgs.nixlore.dev>
In-Reply-To: <515251.rc3174485552@nixpkgs.nixlore.dev>
References: <515251@nixpkgs.nixlore.dev> <515251.rc3174485552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515251#discussion_r3175593577
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/litecli/package.nix b/pkgs/by-name/li/litecli/package.nix
> @@ -47,13 +47,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>      description = "Command-line interface for SQLite";
> -    mainProgram = "litecli";
>      longDescription = ''
>        A command-line client for SQLite databases that has auto-completion and syntax highlighting.
>      '';
>      homepage = "https://litecli.com";
> -    changelog = "https://github.com/dbcli/litecli/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    changelog = "https://github.com/dbcli/litecli/blob/${finalAttrs.src.tag}/CHANGELOG.md";

switched to release changelog
