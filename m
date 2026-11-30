From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zoxide: add nushell integration
Date: Mon, 30 Nov 2026 16:08:01 +0000
Message-ID: <568944.rc4741910305@nixpkgs.nixlore.dev>
In-Reply-To: <568944.patch.79c7821c72ef@nixpkgs.nixlore.dev>
References: <568944@nixpkgs.nixlore.dev> <568944.patch.79c7821c72ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568944#discussion_r4741910305
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zoxide.nix b/nixos/modules/programs/zoxide.nix
> @@ -61,6 +64,13 @@ in
>        fish.interactiveShellInit = mkIf cfg.enableFishIntegration (mkAfter ''
>          ${getExe cfg.package} init fish ${cfgFlags} | source
>        '');
> +      nushell.interactiveShellInit = mkIf cfg.enableNushellIntegration (mkAfter ''

Why is this one mkAfter? Since it is lines does this do anything?
