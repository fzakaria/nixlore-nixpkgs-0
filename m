From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.neovim: disable python3 and ruby providers by default
Date: Fri, 03 Apr 2026 18:17:58 +0000
Message-ID: <506332.rc3033854522@nixpkgs.nixlore.dev>
In-Reply-To: <506332.rc3033594873@nixpkgs.nixlore.dev>
References: <506332@nixpkgs.nixlore.dev> <506332.rc3033594873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506332#discussion_r3033854522
X-GitHub-Login: mrcjkb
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

Hmm, I think it only makes sense for those options where the description is `Enable <something>`.
@teto what are your thoughts on this?

My suggestion isn't blocking, so I'll approve.
