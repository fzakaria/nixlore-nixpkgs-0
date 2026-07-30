From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdl: modernize
Date: Thu, 30 Jul 2026 17:30:32 +0000
Message-ID: <546054.rc3684882363@nixpkgs.nixlore.dev>
In-Reply-To: <546054.patch.862cf2c919fb@nixpkgs.nixlore.dev>
References: <546054@nixpkgs.nixlore.dev> <546054.patch.862cf2c919fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546054#discussion_r3684882363
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qd/qdl/package.nix b/pkgs/by-name/qd/qdl/package.nix
> @@ -10,13 +10,17 @@
> [...]
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "qdl";
>    version = "2.7.1";
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;

can you pleas explain what dose those attributes do?
