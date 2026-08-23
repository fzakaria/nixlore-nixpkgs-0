From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: add linking exception
Date: Sun, 23 Aug 2026 20:23:58 +0000
Message-ID: <555691.rc3839509262@nixpkgs.nixlore.dev>
In-Reply-To: <555691.rc3839055582@nixpkgs.nixlore.dev>
References: <555691@nixpkgs.nixlore.dev> <555691.rc3839055582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555691#discussion_r3839509262
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
> @@ -1035,6 +1029,11 @@ lib.mapAttrs mkLicense (
>        fullName = "Lesser General Public License For Linguistic Resources";
>      };
>  
> +    libgit2LinkingException = {
> +      fullName = "libgit2 Linking Exception";
> +      url = "https://github.com/libgit2/libgit2/blob/0551dfd4ad989b6a3d5683c0d4cf326c6efef929/COPYING";
> +    };
> +

Thanks for catching this, for some reason the SPDX license checker doesn't work on this license exception
