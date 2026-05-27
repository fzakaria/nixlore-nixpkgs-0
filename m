From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thelounge: 4.4.3 -> 4.5.0
Date: Wed, 27 May 2026 12:28:15 +0000
Message-ID: <523351.rc3310751584@nixpkgs.nixlore.dev>
In-Reply-To: <523351.patch.30f8ac748110@nixpkgs.nixlore.dev>
References: <523351@nixpkgs.nixlore.dev> <523351.patch.30f8ac748110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523351#discussion_r3310751584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thelounge/package.nix b/pkgs/by-name/th/thelounge/package.nix
> @@ -37,19 +35,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    hash = "sha256-csVrgsEy9HjSBXxtgNG0hcBrR9COlcadhMQrw6BWPc4=";
> +    hash = "sha256-wgG5AGZvMzdw4QnTNOzAfQGB//VWlV403AgWv4TceGQ=";
>    };
>  
>    nativeBuildInputs = [
> -    nodejs
> +    nodejs-slim
> +    nodejs-slim.npm

Why do we use nodejs-slim if we need npm?
