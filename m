From: "DerTimonius" <DerTimonius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabularis: 0.9.2 -> 0.17.0
Date: Thu, 30 Jul 2026 17:28:44 +0000
Message-ID: <547123.rc3684870094@nixpkgs.nixlore.dev>
In-Reply-To: <547123.rc3684223764@nixpkgs.nixlore.dev>
References: <547123@nixpkgs.nixlore.dev> <547123.rc3684223764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547123#discussion_r3684870094
X-GitHub-Login: DerTimonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabularis/package.nix b/pkgs/by-name/ta/tabularis/package.nix
> @@ -19,33 +19,35 @@ let
>  in
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "tabularis";
> -  version = "0.9.12";
> +  version = "0.17.0";
> +  __structedAttrs = true;

typing is hard 🥲
