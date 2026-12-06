From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxypin: 1.2.6 -> 1.4.0
Date: Sun, 06 Dec 2026 13:23:36 +0000
Message-ID: <587045.rc4816950451@nixpkgs.nixlore.dev>
In-Reply-To: <587045.patch.86ef2d7c3ffe@nixpkgs.nixlore.dev>
References: <587045@nixpkgs.nixlore.dev> <587045.patch.86ef2d7c3ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587045#discussion_r4816950451
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
> @@ -1,6 +1,7 @@
>  { callPackage }:
>  
>  {
> +  code_forge = callPackage ./code_forge { };

why are we adding these? AFAICT they're not being used by the proxypin package?
