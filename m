From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifycli: init at 2.1.0
Date: Wed, 21 Jan 2026 15:27:01 +0000
Message-ID: <467169.rc2713084596@nixpkgs.nixlore.dev>
In-Reply-To: <467169.rc2712948826@nixpkgs.nixlore.dev>
References: <467169@nixpkgs.nixlore.dev> <467169.rc2712948826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467169#discussion_r2713084596
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotifycli/package.nix b/pkgs/by-name/sp/spotifycli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  vendorHash = "sha256-MJtOJ4ZYSspumvPnK0ANL1wvWng9Na4+IlmBCoA80Hw=";
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  postInstall = ''

> (stdenv.buildPlatform.canExecute stdenv.hostPlatform)

Thanks for the review!
