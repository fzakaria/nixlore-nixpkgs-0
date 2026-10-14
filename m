From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Wed, 14 Oct 2026 18:01:52 +0000
Message-ID: <573885.rc4274417018@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.179db620f469@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.179db620f469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4274417018
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/mivisionx/default.nix b/pkgs/development/rocm-modules/mivisionx/default.nix
> @@ -40,7 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
>          "cpu"
>      );
>  
> -  version = "7.2.4";

Incorrect version revert. ('works' in this case because they're the same git commit under the covers)
