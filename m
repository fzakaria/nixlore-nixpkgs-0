From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Mon, 01 Sep 2025 21:29:01 +0000
Message-ID: <438978.rc2314584767@nixpkgs.nixlore.dev>
In-Reply-To: <438978.patch.beb06d518ee4@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.patch.beb06d518ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r2314584767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffel-studio-bin/package.nix b/pkgs/by-name/ei/eiffel-studio-bin/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    hash = "sha256-Tt4u4hydiIXB7FQnaoE/GtJt0gYRMOaVdDDUgMrDJtU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    gtk2-x11
> +    makeWrapper
> +    xorg.libXtst

libXtst is a library and goes into buildInputs like gtk2-x11. Also usually gtk2 should be enough
