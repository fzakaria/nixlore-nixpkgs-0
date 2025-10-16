From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legendsbrowser2: init at 2.0.10
Date: Thu, 16 Oct 2025 11:47:45 +0000
Message-ID: <450632.rc2435600941@nixpkgs.nixlore.dev>
In-Reply-To: <450632@nixpkgs.nixlore.dev>
References: <450632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450632#discussion_r2435600941
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/default.nix b/pkgs/games/dwarf-fortress/default.nix
> @@ -151,17 +149,13 @@ let
>      soundSense = callPackage ./soundsense.nix { };
>  
>      legends-browser = callPackage ./legends-browser { };
> +    legends-browser2 = callPackage ./legends-browser2 { };

Personally I think this should go into pkgs/by-name as it does not depend on anything in the dwarf-fortress package set (and I assume the whole existence of this package set is a legacy case by itself).
