From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/profiles/bashless: init
Date: Fri, 26 Sep 2025 22:24:26 +0000
Message-ID: <435428.rc2383601714@nixpkgs.nixlore.dev>
In-Reply-To: <435428.rc2383567649@nixpkgs.nixlore.dev>
References: <435428@nixpkgs.nixlore.dev> <435428.rc2383567649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435428#discussion_r2383601714
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -36,6 +36,13 @@ in
> [...]
>  
> +    environment.enableShell = lib.mkOption {
> +      default = true;
> +      description = ''
> +        Whether to enable a shell on your system.
> +      '';
> +    };
> +

Also, use `mkEnableOption` :P As is you're missing `type`.
