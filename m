From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk27: init at 27.0.1.1+4
Date: Tue, 20 Oct 2026 23:30:29 +0000
Message-ID: <565775.rc4331432460@nixpkgs.nixlore.dev>
In-Reply-To: <565775.patch.2f730cd5825f@nixpkgs.nixlore.dev>
References: <565775@nixpkgs.nixlore.dev> <565775.patch.2f730cd5825f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565775#discussion_r4331432460
X-GitHub-Login: Infinidoge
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

Would there be any issues with promoting this to be for all OpenJFX in a later PR targeting staging?
