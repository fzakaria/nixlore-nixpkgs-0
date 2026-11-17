From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove unused let in definitions
Date: Tue, 17 Nov 2026 16:28:52 +0000
Message-ID: <478796.rc4602545411@nixpkgs.nixlore.dev>
In-Reply-To: <478796.patch.36566fd9509b@nixpkgs.nixlore.dev>
References: <478796@nixpkgs.nixlore.dev> <478796.patch.36566fd9509b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478796#discussion_r4602545411
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
> @@ -39,7 +39,6 @@ assert libmathdxSupport -> cudaSupport;
>  
>  let
>    effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else args.stdenv;
> -  stdenv = throw "Use effectiveStdenv instead of stdenv directly, as it may be replaced by cudaPackages.backendStdenv";

guard binding
