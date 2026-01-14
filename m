From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] stdenv/darwin: remove workarounds and do cleanup
Date: Wed, 14 Jan 2026 23:12:17 +0000
Message-ID: <463900.rc2692394499@nixpkgs.nixlore.dev>
In-Reply-To: <463900.patch.ad2b074402ac@nixpkgs.nixlore.dev>
References: <463900@nixpkgs.nixlore.dev> <463900.patch.ad2b074402ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463900#discussion_r2692394499
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -28,6 +28,7 @@ assert crossSystem == localSystem;
>  let
>    inherit (localSystem) system;
>  
> +  llvmVersion = "21"; # This needs to be updated when the default LLVM version is changed.

I assume we can’t get this out of the package set for infrec reasons?
