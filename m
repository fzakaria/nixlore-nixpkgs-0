From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Wed, 04 Feb 2026 21:18:04 +0000
Message-ID: <487045.rc2766015791@nixpkgs.nixlore.dev>
In-Reply-To: <487045.r3753353633@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.r3753353633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2766015791
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -38,6 +38,10 @@ in
>    options.programs.steam = {
>      enable = lib.mkEnableOption "steam";
>  
> +    millennium = {
> +      enable = lib.mkEnableOption "Enable Millennium, a steam plugin and theme framework";

The description text should not start with "Enable" as mkEnableOption already generates text in the format "Whether to enable ...". The description should be just the noun phrase describing what is being enabled. Change to: `enable = lib.mkEnableOption "Millennium, a steam plugin and theme framework";`
```suggestion
      enable = lib.mkEnableOption "Millennium, a steam plugin and theme framework";
```
