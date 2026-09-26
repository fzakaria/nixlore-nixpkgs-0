From: "Noah765" <Noah765@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] treewide: fix homepages [2/10]
Date: Sat, 26 Sep 2026 10:32:35 +0000
Message-ID: <566990.rc4111101058@nixpkgs.nixlore.dev>
In-Reply-To: <566990.patch.fd2e76de2c66@nixpkgs.nixlore.dev>
References: <566990@nixpkgs.nixlore.dev> <566990.patch.fd2e76de2c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566990#discussion_r4111101058
X-GitHub-Login: Noah765
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rinf_cli/package.nix b/pkgs/by-name/ri/rinf_cli/package.nix
> @@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    meta = {
>      description = "Framework for creating cross-platform Rust apps leveraging Flutter";
> -    homepage = "https://rinf.cunarist.com";
> +    homepage = "https://github.com/cunarist/rinf";

The site is still online, it got moved to https://cunarist.github.io/rinf
