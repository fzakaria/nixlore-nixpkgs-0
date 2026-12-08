From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxypin: 1.2.6 -> 1.4.0
Date: Tue, 08 Dec 2026 10:38:53 +0000
Message-ID: <587045.rc4839465450@nixpkgs.nixlore.dev>
In-Reply-To: <587045.rc4816950451@nixpkgs.nixlore.dev>
References: <587045@nixpkgs.nixlore.dev> <587045.rc4816950451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587045#discussion_r4839465450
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

This was added here: [https://github.com/NixOS/nixpkgs/blob/9aa2ed1cc2cd64eb23d046ac943f5fa9c95ac1ea/pkgs/build-support/dart/build-dart-application/default.nix#L226](https://github.com/NixOS/nixpkgs/blob/9aa2ed1cc2cd64eb23d046ac943f5fa9c95ac1ea/pkgs/build-support/dart/build-dart-application/default.nix#L226), but it is actually used in `package_config.json` here: [https://github.com/NixOS/nixpkgs/blob/9aa2ed1cc2cd64eb23d046ac943f5fa9c95ac1ea/pkgs/build-support/dart/build-dart-application/hooks/dart-config-hook.sh#L11](https://github.com/NixOS/nixpkgs/blob/9aa2ed1cc2cd64eb23d046ac943f5fa9c95ac1ea/pkgs/build-support/dart/build-dart-application/hooks/dart-config-hook.sh#L11)
