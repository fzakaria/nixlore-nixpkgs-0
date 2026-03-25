From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equibop: 3.1.8 -> 3.1.9
Date: Wed, 25 Mar 2026 14:13:32 +0000
Message-ID: <495259.rc2988530516@nixpkgs.nixlore.dev>
In-Reply-To: <495259.rc2926967617@nixpkgs.nixlore.dev>
References: <495259@nixpkgs.nixlore.dev> <495259.rc2926967617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495259#discussion_r2988530516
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

bun being a royal pain in the ass probably, this thread got burried under my radar. I'll rebase ontop of a more recent nixpkgs rev and try generating the hashes again.
