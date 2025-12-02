From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Tue, 02 Dec 2025 17:42:37 +0000
Message-ID: <461699.rc2582217813@nixpkgs.nixlore.dev>
In-Reply-To: <461699.rc2581561993@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.rc2581561993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2582217813
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/wrapper.nix b/pkgs/games/cataclysm-dda/wrapper.nix
> @@ -1,50 +1,15 @@
> [...]
> -      do
> -          if [ -e "$script" ]; then
> -              replaceProgram "$script"
> -          fi
> -      done
> -    '';
> -  }
> +  paths = [ unwrapped ] ++ mods;

Hm I tested the `withMods` function with `undead-people` before and it worked fine. Maybe it was with one of the forks.
