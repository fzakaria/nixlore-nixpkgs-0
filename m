From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: drop libgcrypt
Date: Wed, 16 Sep 2026 10:18:56 +0000
Message-ID: <563825.rc4024905949@nixpkgs.nixlore.dev>
In-Reply-To: <563825.rc4024869947@nixpkgs.nixlore.dev>
References: <563825@nixpkgs.nixlore.dev> <563825.rc4024869947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563825#discussion_r4024905949
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
> @@ -231,7 +230,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    propagatedBuildInputs = [
>      gnutls
> -    libgcrypt

my gha review is still running:
https://github.com/Letgamer/nixpkgs-review-gha/actions/runs/35077661351/job/104733859243
