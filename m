From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rime-flypy: init at 20240827
Date: Sat, 27 Dec 2025 12:53:50 +0000
Message-ID: <474482.rc2649125917@nixpkgs.nixlore.dev>
In-Reply-To: <474482@nixpkgs.nixlore.dev>
References: <474482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474482#discussion_r2649125917
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-flypy/package.nix b/pkgs/by-name/ri/rime-flypy/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  stdenvNoCC,
> +  librime,
> +  ...
> +}:
> +stdenvNoCC.mkDerivation rec {
> +  pname = "rime-flypy";
> +  version = "20240827";
> +  srcs = [

Do not use srcs, use rime-flypy as src
