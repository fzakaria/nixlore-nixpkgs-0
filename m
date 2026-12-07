From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxypin: 1.2.6 -> 1.4.0
Date: Mon, 07 Dec 2026 07:57:13 +0000
Message-ID: <587045.rc4822387551@nixpkgs.nixlore.dev>
In-Reply-To: <587045.rc4816950451@nixpkgs.nixlore.dev>
References: <587045@nixpkgs.nixlore.dev> <587045.rc4816950451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587045#discussion_r4822387551
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
> @@ -1,6 +1,7 @@
>  { callPackage }:
>  
>  {
> +  code_forge = callPackage ./code_forge { };

https://github.com/wanghongenpin/proxypin/blob/88c7edd4b6fd40ca3065eba57f3c36bf09a9a956/pubspec.yaml#L55
