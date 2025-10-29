From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: hardcode meta.description to a string
Date: Wed, 29 Oct 2025 00:00:42 +0000
Message-ID: <456618.rc2471390772@nixpkgs.nixlore.dev>
In-Reply-To: <456618.patch.99323ef3a424@nixpkgs.nixlore.dev>
References: <456618@nixpkgs.nixlore.dev> <456618.patch.99323ef3a424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456618#discussion_r2471390772
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celestegame/package.nix b/pkgs/by-name/ce/celestegame/package.nix
> @@ -70,7 +70,7 @@ let
>      name = "Celeste";
>      desktopName = "Celeste";
>      genericName = "Celeste";
> -    comment = celeste.meta.description;
> +    comment = "Celeste 64: Fragments of the Mountain";

The desktop comment describes a different game. This package is for the original 2D Celeste game (described in celeste.nix as '2D platformer game about climing a mountain'), but this comment describes Celeste 64, which is a separate package. The comment should match the actual game being packaged.
```suggestion
    comment = "2D platformer game about climbing a mountain";
```
