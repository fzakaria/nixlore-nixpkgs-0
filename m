From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rosec: init at 0.0.28
Date: Sun, 31 May 2026 17:51:49 +0000
Message-ID: <519494.rc3330664827@nixpkgs.nixlore.dev>
In-Reply-To: <519494.patch.a4d7562390d0@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev> <519494.patch.a4d7562390d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494#discussion_r3330664827
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -663,6 +663,16 @@ let
>            '';
>          };
>  
> +        enableRosec = lib.mkOption {

nit: For new features, prefer an option format like `rosec.enable` so that new `rosec` options could be added without renaming the enable option. See `failDelay` just below for an example.
