From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscar64: init at 1.32.263
Date: Sun, 24 Aug 2025 14:03:47 +0000
Message-ID: <436298.rc2296674168@nixpkgs.nixlore.dev>
In-Reply-To: <436298.patch.dd1d4c2bfada@nixpkgs.nixlore.dev>
References: <436298@nixpkgs.nixlore.dev> <436298.patch.dd1d4c2bfada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436298#discussion_r2296674168
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscar64/package.nix b/pkgs/by-name/os/oscar64/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "-C ./make"
> +    "prefix=$(out)"
> +  ];
> +
> +  buildFlags = [ "compiler" ];
> +
> +  buildInputs = lib.optionals stdenv.isLinux [
> +    xorg.libX11

`libX11` can be imported directly, this that's a nit
