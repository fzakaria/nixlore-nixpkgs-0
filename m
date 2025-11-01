From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] web-apps: init at 2.0.1
Date: Sat, 01 Nov 2025 15:59:49 +0000
Message-ID: <457517.rc2483776692@nixpkgs.nixlore.dev>
In-Reply-To: <457517.rc2483727605@nixpkgs.nixlore.dev>
References: <457517@nixpkgs.nixlore.dev> <457517.rc2483727605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457517#discussion_r2483776692
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/web-apps/package.nix b/pkgs/by-name/we/web-apps/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    pkg-config
> +    makeBinaryWrapper
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/dev-heppen-webapps \
> +      --prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [

yes it does take care of it
