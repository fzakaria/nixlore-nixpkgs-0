From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niimblue: init at 0-unstable-2026-05-04
Date: Wed, 20 May 2026 19:51:42 +0000
Message-ID: <511882.rc3276749156@nixpkgs.nixlore.dev>
In-Reply-To: <511882.patch.ecf4b2b14b0d@nixpkgs.nixlore.dev>
References: <511882@nixpkgs.nixlore.dev> <511882.patch.ecf4b2b14b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511882#discussion_r3276749156
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niimblue/package.nix b/pkgs/by-name/ni/niimblue/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    mkdir -p $out
> +    cp -r dist/* $out
> +    runHook postInstall
> +  '';
> +
> +  __structuredAttrs = true;
> +
> +  npmDepsHash = "sha256-6Rw6wbA6UEGboh6NYH73HyKGSv/mIyRkZoVkHjzgjm4=";

make sure you recalculate the `npmDepsHash` after using `npm-lockfile-fix`
