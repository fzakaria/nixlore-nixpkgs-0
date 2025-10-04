From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mesa: drop; various: use correct 'mesa'
Date: Sat, 04 Oct 2025 02:50:51 +0000
Message-ID: <448408.rc2403681183@nixpkgs.nixlore.dev>
In-Reply-To: <448408.rc2403677837@nixpkgs.nixlore.dev>
References: <448408@nixpkgs.nixlore.dev> <448408.rc2403677837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448408#discussion_r2403681183
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -20646,5 +20660,7 @@ self: super: with self; {
>  
>    zxing-cpp = callPackage ../development/python-modules/zxing-cpp { libzxing-cpp = pkgs.zxing-cpp; };
>  
> +  # mesa = callPackage ../development/python-modules/mesa { };
> +

Oops, meant to do so!
