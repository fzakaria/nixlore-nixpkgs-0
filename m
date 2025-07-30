From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libhsts: fix build with gettext 0.25.0, adopt; wget2: fix build with gettext 0.25.0
Date: Wed, 30 Jul 2025 02:28:35 +0000
Message-ID: <429170.rc2241396824@nixpkgs.nixlore.dev>
In-Reply-To: <429170.patch.483a4853a57d@nixpkgs.nixlore.dev>
References: <429170@nixpkgs.nixlore.dev> <429170.patch.483a4853a57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429170#discussion_r2241396824
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhsts/package.nix b/pkgs/by-name/li/libhsts/package.nix
> @@ -43,19 +53,14 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> -  outputs = [
> -    "out"
> -    "dev"
> -  ];
> -
>    meta = with lib; {

with lib; is still here. also might as well change it in wget2 package as well.
