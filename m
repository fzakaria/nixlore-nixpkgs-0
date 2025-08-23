From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ziptools: init at 0.1.0
Date: Sat, 23 Aug 2025 02:01:04 +0000
Message-ID: <436029.rc2295016638@nixpkgs.nixlore.dev>
In-Reply-To: <436029.rc2295011905@nixpkgs.nixlore.dev>
References: <436029@nixpkgs.nixlore.dev> <436029.rc2295011905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436029#discussion_r2295016638
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziptools/package.nix b/pkgs/by-name/zi/ziptools/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "ziptools";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "RossComputerGuy";
> +    repo = "ziptools";
> +    rev = finalAttrs.version;

Oops, forgot about that. Fixed.
