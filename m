From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Sun, 24 May 2026 19:55:26 +0000
Message-ID: <453557.rc3295219775@nixpkgs.nixlore.dev>
In-Reply-To: <453557.patch.9a2f22270ca6@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.patch.9a2f22270ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r3295219775
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libeconf/package.nix b/pkgs/by-name/li/libeconf/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libeconf";
> +  version = "0.8.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "openSUSE";
> +    repo = "libeconf";
> +    rev = "v${finalAttrs.version}";

Non‐blocking nit: should perhaps use `tag`.
