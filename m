From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.chardet: 6.0.0 -> 7.2.0
Date: Wed, 25 Nov 2026 19:38:57 +0000
Message-ID: <590800.rc4699952226@nixpkgs.nixlore.dev>
In-Reply-To: <590800.r6063858397@nixpkgs.nixlore.dev>
References: <590800@nixpkgs.nixlore.dev> <590800.r6063858397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590800#discussion_r4699952226
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3128,6 +3128,8 @@ self: super: with self; {
>  
>    chardet_5 = callPackage ../development/python-modules/chardet/5.nix { };
>  
> +  chardet_6 = callPackage ../development/python-modules/chardet/6.nix { };

Why do we need this?
