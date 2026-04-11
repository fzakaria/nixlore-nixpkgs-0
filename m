From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equibop: 3.1.8 -> 3.1.9
Date: Sat, 11 Apr 2026 13:16:26 +0000
Message-ID: <495259.rc3068043136@nixpkgs.nixlore.dev>
In-Reply-To: <495259.rc2926967617@nixpkgs.nixlore.dev>
References: <495259@nixpkgs.nixlore.dev> <495259.rc2926967617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495259#discussion_r3068043136
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eq/equibop/node-modules.nix b/pkgs/by-name/eq/equibop/node-modules.nix
> @@ -50,8 +50,8 @@ stdenvNoCC.mkDerivation {
>  
>    outputHash =
>      {
> -      x86_64-linux = "sha256-os/+0Xb3N1NMtTMP/G9bhELoQF3kDfqzuKUP5RcelJI=";
> -      aarch64-linux = "sha256-EvHJQGtW62AOyMnWAEK0HsrwU875JrbMeqD+ctBEI3k=";
> +      x86_64-linux = "sha256-pJp4l0QJAg42gj/R4bq4P1iVtMehkvNs7hv9/3RmNsI=";
> +      aarch64-linux = "sha256-pJp4l0QJAg42gj/R4bq4P1iVtMehkvNs7hv9/3RmNsI="; # hash differs sometimes

I think it might just be me doing cross comp wrong, I'll update this with the hash you have provided.
