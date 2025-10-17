From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 2.0.17 -> 2.0.20
Date: Fri, 17 Oct 2025 02:49:20 +0000
Message-ID: <452660.rc2438079822@nixpkgs.nixlore.dev>
In-Reply-To: <452660.patch.4e4b022ed11b@nixpkgs.nixlore.dev>
References: <452660@nixpkgs.nixlore.dev> <452660.patch.4e4b022ed11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452660#discussion_r2438079822
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -7,11 +7,11 @@
>  }:
>  buildNpmPackage (finalAttrs: {
>    pname = "claude-code";
> -  version = "2.0.17";
> +  version = "2.0.20";

It seems that you don't update lockfile
