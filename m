From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfspeedtest: 2.3.0 -> 2.3.1
Date: Fri, 11 Dec 2026 00:19:46 +0000
Message-ID: <600024.rc4881297608@nixpkgs.nixlore.dev>
In-Reply-To: <600024.patch.1b487f79bf87@nixpkgs.nixlore.dev>
References: <600024@nixpkgs.nixlore.dev> <600024.patch.1b487f79bf87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600024#discussion_r4881297608
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfspeedtest/package.nix b/pkgs/by-name/cf/cfspeedtest/package.nix
> @@ -11,7 +11,7 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "cfspeedtest";
> -  version = "2.3.0";
> +  version = "2.3.1";

doesn't build on Darwin, block
