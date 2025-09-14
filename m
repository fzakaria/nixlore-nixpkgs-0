From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripplerx: init at 1.5.18
Date: Sun, 14 Sep 2025 16:45:41 +0000
Message-ID: <442930.rc2347432362@nixpkgs.nixlore.dev>
In-Reply-To: <442930.rc2347428323@nixpkgs.nixlore.dev>
References: <442930@nixpkgs.nixlore.dev> <442930.rc2347428323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442930#discussion_r2347432362
X-GitHub-Login: eljamm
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

Yes, and the build fails if it can't write there.
