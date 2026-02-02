From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] papra: init at 26.2.2, nixos/papra: init
Date: Mon, 02 Feb 2026 00:04:30 +0000
Message-ID: <485134.rc2752148117@nixpkgs.nixlore.dev>
In-Reply-To: <485134.patch.189afacd24af@nixpkgs.nixlore.dev>
References: <485134@nixpkgs.nixlore.dev> <485134.patch.189afacd24af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485134#discussion_r2752148117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papra/package.nix b/pkgs/by-name/pa/papra/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "papra";
> +  version = "26.1.0";
> +  src = fetchFromGitHub {
> +    owner = "papra-hq";
> +    repo = "papra";
> +    rev = "@papra/app@${finalAttrs.version}";

Can we use tag?
