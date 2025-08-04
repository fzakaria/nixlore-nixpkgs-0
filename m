From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ycmd: unstable-2023-11-06 -> unstable-2025-06-16
Date: Mon, 04 Aug 2025 05:24:07 +0000
Message-ID: <430772.rc2250429807@nixpkgs.nixlore.dev>
In-Reply-To: <430772.patch.4d48a4e93b9f@nixpkgs.nixlore.dev>
References: <430772@nixpkgs.nixlore.dev> <430772.patch.4d48a4e93b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430772#discussion_r2250429807
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yc/ycmd/package.nix b/pkgs/by-name/yc/ycmd/package.nix
> @@ -28,8 +28,8 @@ stdenv.mkDerivation {
>    src = fetchFromGitHub {
>      owner = "ycm-core";
>      repo = "ycmd";
> -    rev = "0607eed2bc211f88f82657b7781f4fe66579855b";
> -    hash = "sha256-SzEcMQ4lX7NL2/g9tuhA6CaZ8pX/DGs7Fla/gr+RcOU=";
> +    rev = "9160b4eee67ea61c8501bad36d061bcec5340021";
> +    sha256 = "MSzYX1vXuhd4TNxUfHWaRu7O0r89az1XjZBIZ6B3gBk=";

Nope, `hash` is preferred nowadays
