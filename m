From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vscode: init
Date: Thu, 17 Jul 2025 16:05:59 +0000
Message-ID: <425996.rc2213753196@nixpkgs.nixlore.dev>
In-Reply-To: <425996.rc2213586806@nixpkgs.nixlore.dev>
References: <425996@nixpkgs.nixlore.dev> <425996.rc2213586806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425996#discussion_r2213753196
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vscode.nix b/nixos/modules/programs/vscode.nix
> @@ -0,0 +1,61 @@
> [...]
> +    defaultEditor = lib.mkEnableOption "" // {
> +      description = ''
> +        When enabled, configures Vscode to be the default editor
> +        using the EDITOR environment variable.
> +      '';
> +    };
> +
> +    package = lib.mkPackageOption pkgs "vscode" { };

Will do.
