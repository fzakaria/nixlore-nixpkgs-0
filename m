From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tocaia: init at 0.9.0
Date: Thu, 16 Oct 2025 13:59:18 +0000
Message-ID: <452598.rc2436037383@nixpkgs.nixlore.dev>
In-Reply-To: <452598.patch.94d2bea2af56@nixpkgs.nixlore.dev>
References: <452598@nixpkgs.nixlore.dev> <452598.patch.94d2bea2af56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452598#discussion_r2436037383
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tocaia/package.nix b/pkgs/by-name/to/tocaia/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-Np+Awn5KGoAbeoUEkcAeVwnNCqI2Iy+19Zj1RkNfgXU=";
> +  };
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {

Missing description.
