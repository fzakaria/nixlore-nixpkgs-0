From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balatro: add requireFile message
Date: Mon, 22 Sep 2025 21:57:03 +0000
Message-ID: <441819.rc2370391528@nixpkgs.nixlore.dev>
In-Reply-To: <441819.patch.6a4dc1b8d7e6@nixpkgs.nixlore.dev>
References: <441819@nixpkgs.nixlore.dev> <441819.patch.6a4dc1b8d7e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441819#discussion_r2370391528
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
> @@ -18,6 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      name = "Balatro-${finalAttrs.version}.exe";
>      url = "https://store.steampowered.com/app/2379780/Balatro/";
> +    message = ''
> +      Balatro cannot be automatically downloaded. Please download
> +      it from Steam, locate the Balatro.exe on disk, likely in
> +      ~/.local/share/Steam/steamapps/common/Balatro/, then upload it
> +      to your nix store with nix-store --add-fixed sha256 Balatro.exe.
> +    '';

The exe name is dependent on the version, it could be nice to indicate it, otherwise adding `Balatro.exe` as it wont work!
