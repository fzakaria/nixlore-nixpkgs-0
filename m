From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] citrix_workspace: 26.01.0.150 -> 26.04.0.73
Date: Wed, 25 Nov 2026 16:21:20 +0000
Message-ID: <529980.rc4697619551@nixpkgs.nixlore.dev>
In-Reply-To: <529980.patch.b1e7b3758e8f@nixpkgs.nixlore.dev>
References: <529980@nixpkgs.nixlore.dev> <529980.patch.b1e7b3758e8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529980#discussion_r4697619551
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/citrix-workspace/package.nix b/pkgs/by-name/ci/citrix-workspace/package.nix
> @@ -390,69 +370,65 @@ stdenv.mkDerivation rec {
> [...]
> +              -e "s#^Exec=.*#Exec=$out/bin/adapter %f#" \
>                "$desktop"
>              ;;
>          esac
>        done
>  
> -      # We introduce a dependency on the source file so that it need not be redownloaded everytime
> -      echo $src >> "$out/share/workspace_dependencies.pin"

Was there any discussion on why this was dropped? My very first upgrade on 26.11pre crashed because the tarball had been garbage collected..
