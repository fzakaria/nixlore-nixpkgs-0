From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: 1.0.0-rc.1 -> 1.0.0-rc.2
Date: Sat, 15 Aug 2026 16:20:07 +0000
Message-ID: <552874.rc3789746390@nixpkgs.nixlore.dev>
In-Reply-To: <552874.patch.05470d45ba35@nixpkgs.nixlore.dev>
References: <552874@nixpkgs.nixlore.dev> <552874.patch.05470d45ba35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552874#discussion_r3789746390
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
> @@ -50,30 +52,32 @@ let
> [...]
> +  cargoHash = "sha256-UM0Fewx87npHYCZU5K/MQ5FofoojuAaQ7g/dEIF3KF4=";
>  
>    nativeBuildInputs = [
>      protobuf
>      cacert
>    ];
>  
> +  inherit console;

This probably also should go into passthru?
