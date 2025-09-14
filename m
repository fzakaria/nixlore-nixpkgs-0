From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripplerx: init at 1.5.18
Date: Sun, 14 Sep 2025 16:36:37 +0000
Message-ID: <442930.rc2347428323@nixpkgs.nixlore.dev>
In-Reply-To: <442930.patch.eb6d0c29a2dd@nixpkgs.nixlore.dev>
References: <442930@nixpkgs.nixlore.dev> <442930.patch.eb6d0c29a2dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442930#discussion_r2347428323
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ripplerx/package.nix b/pkgs/by-name/ri/ripplerx/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  };
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    writableTmpDirAsHomeHook # fontconfig cache + $HOME/.{lv2,vst3}

are these get created during build?
