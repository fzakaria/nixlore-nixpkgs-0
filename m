From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] empserver: disable tests on aarch64-linux
Date: Sat, 14 Nov 2026 20:39:10 +0000
Message-ID: <588160.rc4575553221@nixpkgs.nixlore.dev>
In-Reply-To: <588160.patch.840d2893aee6@nixpkgs.nixlore.dev>
References: <588160@nixpkgs.nixlore.dev> <588160.patch.840d2893aee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588160#discussion_r4575553221
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/empserver/package.nix b/pkgs/by-name/em/empserver/package.nix
> @@ -55,7 +55,10 @@ stdenv.mkDerivation (finalAttrs: {
>      ./bootstrap
>    '';
>  
> -  doCheck = true;
> +  # The smoke-test fails on aarch64-linux (journal.log mismatch);
> +  # disable the check phase there until it is fixed upstream.

Is upstream aware of it?
Is there an existing issue you could link against?
