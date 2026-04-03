From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.neovim: disable python3 and ruby providers by default
Date: Fri, 03 Apr 2026 23:21:58 +0000
Message-ID: <506332.rc3034721498@nixpkgs.nixlore.dev>
In-Reply-To: <506332.rc3033594873@nixpkgs.nixlore.dev>
References: <506332@nixpkgs.nixlore.dev> <506332.rc3033594873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506332#discussion_r3034721498
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
> @@ -51,13 +51,13 @@ in
> [...]
>      };
>  
>      withPython3 = lib.mkOption {
>        type = lib.types.bool;
> -      default = true;
> +      default = false;
>        description = "Enable Python 3 provider.";
>      };

good suggestion yet I dont want to bother @name-tar-xz more as he already helped doing this update and the change is cosmetic.
