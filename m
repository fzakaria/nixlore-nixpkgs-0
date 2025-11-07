From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Fri, 07 Nov 2025 12:09:23 +0000
Message-ID: <455502.rc2503162141@nixpkgs.nixlore.dev>
In-Reply-To: <455502.rc2501502730@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.rc2501502730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2503162141
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +      url = "https://github.com/nodejs/corepack/commit/29b29fe5ff79749da1ecd680cd816493ca568841.patch?full_index=1";
> +      hash = "sha256-q8/j1MXtd5fvlZFraK2bAd7q9rPn8s/x6tKszdyi7q0=";
> +    })
> +  ];
> +
> +  inherit nodejs;
> +  nativeBuildInputs = [
> +    finalAttrs.nodejs

See https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2503149299
