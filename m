From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Tue, 13 Jan 2026 11:13:01 +0000
Message-ID: <471712.rc2685942942@nixpkgs.nixlore.dev>
In-Reply-To: <471712.rc2682820174@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev> <471712.rc2682820174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#discussion_r2685942942
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +  patches = [
> +    ./fix-click-api.patch
> +  ];
> +
> +  nativeBuildInputs = [
> +    python3Packages.poetry-core
> +    python3Packages.pythonRelaxDepsHook

Done.
