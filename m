From: "name-tar-xz" <name-tar-xz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.neovim: disable python3 and ruby providers by default
Date: Fri, 03 Apr 2026 17:53:10 +0000
Message-ID: <506332.rc3033771019@nixpkgs.nixlore.dev>
In-Reply-To: <506332.rc3033594873@nixpkgs.nixlore.dev>
References: <506332@nixpkgs.nixlore.dev> <506332.rc3033594873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506332#discussion_r3033771019
X-GitHub-Login: name-tar-xz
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

Should I change the rest of the options in the module too?
Every other boolean option which defaults to false in the neovim modules uses `lib.mkOption` instead.
