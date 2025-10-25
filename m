From: "Lachstec" <Lachstec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orbbec-sdk: init at 1.10.27
Date: Sat, 25 Oct 2025 07:16:27 +0000
Message-ID: <454259.rc2462632390@nixpkgs.nixlore.dev>
In-Reply-To: <454259.rc2462356393@nixpkgs.nixlore.dev>
References: <454259@nixpkgs.nixlore.dev> <454259.rc2462356393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454259#discussion_r2462632390
X-GitHub-Login: Lachstec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbbec-sdk/package.nix b/pkgs/by-name/or/orbbec-sdk/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  buildInputs = [
> +    stdenv.cc.cc
> +    stdenv.cc.cc.lib
> +    libGL
> +  ];
> +
> +  installPhase = ''

added calls to the preInstall and postInstall hooks
