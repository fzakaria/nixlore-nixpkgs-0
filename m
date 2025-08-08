From: "pelikanade" <pelikanade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: init at 1.11.3-19358
Date: Fri, 08 Aug 2025 04:57:52 +0000
Message-ID: <427676.rc2261935035@nixpkgs.nixlore.dev>
In-Reply-To: <427676.rc2261932494@nixpkgs.nixlore.dev>
References: <427676@nixpkgs.nixlore.dev> <427676.rc2261932494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427676#discussion_r2261935035
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbstack/package.nix b/pkgs/by-name/or/orbstack/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +      hash = "sha256-/zujkmctMdJUm3d7Rjjeic8QrvWSlEAUhjFgouBXeNw=";
> +    };
> +    x86_64-darwin = fetchurl {
> +      url = "https://cdn-updates.orbstack.dev/amd64/OrbStack_v1.11.3_19358_amd64.dmg";
> +      hash = "sha256-oLOTKekDU880p9DtzcR/muwzPuFA3vu789aEYNFbcx8=";
> +    };
> +  };
> +in

`19358` is the build version of `orbstack` and will change on every update.

I suggest we hardcode the entire url so we can easily replace it in the update script (see: update.sh)
