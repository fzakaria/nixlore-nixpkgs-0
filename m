From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk27: init at 27.0.1.1+4
Date: Wed, 21 Oct 2026 14:39:14 +0000
Message-ID: <565775.rc4338178991@nixpkgs.nixlore.dev>
In-Reply-To: <565775.rc4331432460@nixpkgs.nixlore.dev>
References: <565775@nixpkgs.nixlore.dev> <565775.rc4331432460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565775#discussion_r4338178991
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
> @@ -64,6 +69,9 @@ stdenv.mkDerivation {
>  
>    inherit (source) src;
>  
> +  __structuredAttrs = lib.versionAtLeast featureVersion "27";
> +  strictDeps = lib.versionAtLeast featureVersion "27";

There could be more rebuilds, idk.
EDIT: well in a later PR there won't be any problem
