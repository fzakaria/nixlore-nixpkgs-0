From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.livekit-api: 1.0.12 -> 1.0.6
Date: Sun, 28 Sep 2025 00:19:25 +0000
Message-ID: <440580.rc2384399440@nixpkgs.nixlore.dev>
In-Reply-To: <440580.rc2372068422@nixpkgs.nixlore.dev>
References: <440580@nixpkgs.nixlore.dev> <440580.rc2372068422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440580#discussion_r2384399440
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/livekit-api/default.nix b/pkgs/development/python-modules/livekit-api/default.nix
> @@ -13,14 +13,14 @@
>  
>  buildPythonPackage rec {
>    pname = "livekit-api";
> -  version = "1.0.12";
> +  version = "1.0.5";

I think it is like this PR https://github.com/NixOS/nixpkgs/pull/444731

It uses the wrong prefix...
