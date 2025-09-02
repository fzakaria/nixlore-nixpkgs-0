From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] why3find: init at 1.2.0
Date: Tue, 02 Sep 2025 10:00:23 +0000
Message-ID: <439428.rc2315585364@nixpkgs.nixlore.dev>
In-Reply-To: <439428.patch.81d11d122671@nixpkgs.nixlore.dev>
References: <439428@nixpkgs.nixlore.dev> <439428.patch.81d11d122671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439428#discussion_r2315585364
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/why3find/package.nix b/pkgs/by-name/wh/why3find/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +with ocamlPackages;
> +buildDunePackage {
> +  pname = "why3find";
> +  version = "1.2.0";
> +
> +  src = fetchurl {

please use fetchFromGitLab
