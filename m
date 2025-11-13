From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Thu, 13 Nov 2025 08:08:33 +0000
Message-ID: <455683.rc2522181712@nixpkgs.nixlore.dev>
In-Reply-To: <455683.rc2519688143@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.rc2519688143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r2522181712
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/package.nix b/pkgs/by-name/cu/cubyz/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  version = "0.0.1";
> +  pname = "cubyz";
> +  src = fetchFromGitHub {
> +    owner = "pixelguys";
> +    repo = "cubyz";
> +    tag = finalAttrs.version;
> +    hash = "sha256-8dceQWoTUJHkClKiFH573gvi94SmTSiSl42Rh9+sPoE=";

No, this is my mistake, good catch, fixed
