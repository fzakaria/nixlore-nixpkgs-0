From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jumanpp: 2.0.0-rc3 -> 2.0.0-rc4 and fix build error in aarch64-darwin
Date: Sat, 04 Oct 2025 17:47:17 +0000
Message-ID: <448581.rc2404112200@nixpkgs.nixlore.dev>
In-Reply-To: <448581.patch.2e120b50c1ac@nixpkgs.nixlore.dev>
References: <448581@nixpkgs.nixlore.dev> <448581.patch.2e120b50c1ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448581#discussion_r2404112200
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumanpp/package.nix b/pkgs/by-name/ju/jumanpp/package.nix
> @@ -10,34 +10,13 @@
> [...]
>    src = fetchurl {
>      url = "https://github.com/ku-nlp/${pname}/releases/download/v${version}/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-ASdr6qbkSe71M7QmuuwidCa4xQhDVoXBJ2XqvSY53pQ=";
> +    sha256 = "sha256-qyy0mTBrH3y8OBIVXuTHIDV+AbQIvCIA7rzhbI2b8y8=";
>    };
>  
> -  patches = [
> -    ./0001-Exclude-all-tests-from-the-build.patch

Please delete this file as well, since it's not needed anymore
