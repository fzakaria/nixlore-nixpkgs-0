From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Thu, 13 Nov 2025 08:21:43 +0000
Message-ID: <455683.rc2522248110@nixpkgs.nixlore.dev>
In-Reply-To: <455683.rc2521643138@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.rc2521643138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r2522248110
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/assets.nix b/pkgs/by-name/cu/cubyz/assets.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "PixelGuys";
> +    repo = "Cubyz-Assets";
> +    rev = "fc6e9a79b7806fe753799ac0ebe83735da9cd999";
> +    hash = "sha256-adMgfoAlyqRTIO8R42djn6FbLoDpFZDcWQdbm9f0p+A=";
> +  };
> +
> +  dontBuild = true;

This felt like the best way to go about it at the time, should i move that to package.nix?
