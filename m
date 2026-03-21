From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: 2601 -> 2603
Date: Sat, 21 Mar 2026 19:50:24 +0000
Message-ID: <498691.rc2970086702@nixpkgs.nixlore.dev>
In-Reply-To: <498691.patch.88b3bbd7a1cf@nixpkgs.nixlore.dev>
References: <498691@nixpkgs.nixlore.dev> <498691.patch.88b3bbd7a1cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498691#discussion_r2970086702
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -183,6 +193,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional withQt qt6.wrapQtAppsHook;
>  
>    buildInputs = [
> +    jemalloc

What is this new dependency about?
