From: "Theaninova" <Theaninova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Wed, 12 Nov 2025 20:17:18 +0000
Message-ID: <455683.rc2519688143@nixpkgs.nixlore.dev>
In-Reply-To: <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r2519688143
X-GitHub-Login: Theaninova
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

Works great for me, just had to change the hash for 0.0.1.

```suggestion
    hash = "sha256-SbMRr4kktwagYUyVBKFZLOwgSmkPngV8NbwkJRk2Zvg=";
```

Starting the game gives a brief error
```sh
❯ Cubyz
/run/current-system/sw/bin/Cubyz: line 51: cd: /home/theaninova/.config/cubyz: No such file or directory
```

Which is solved by simply creating the directory (is that just an issue with the game?)
