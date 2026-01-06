From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloud-hypervisor: remove cargo test restriction + add phip1611 as maintainer
Date: Tue, 06 Jan 2026 09:09:04 +0000
Message-ID: <477388.rc2664203703@nixpkgs.nixlore.dev>
In-Reply-To: <477388.patch.79436314ad6a@nixpkgs.nixlore.dev>
References: <477388@nixpkgs.nixlore.dev> <477388.patch.79436314ad6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477388#discussion_r2664203703
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
> @@ -30,18 +30,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    env.OPENSSL_NO_VENDOR = true;
>  
> -  cargoTestFlags = [

FYI: as we have a proper workspace (virtual manifest) now in CHV, `--workspace` is the default for `cargo test`
