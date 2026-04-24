From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fosrl-newt: mark broken for Darwin; fosrl-{newt,olm}: enable __structuredAttrs
Date: Fri, 24 Apr 2026 12:50:25 +0000
Message-ID: <509882.rc3137786621@nixpkgs.nixlore.dev>
In-Reply-To: <509882.rc3137707663@nixpkgs.nixlore.dev>
References: <509882@nixpkgs.nixlore.dev> <509882.rc3137707663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509882#discussion_r3137786621
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-newt/package.nix b/pkgs/by-name/fo/fosrl-newt/package.nix
> @@ -33,6 +33,8 @@ buildGoModule (finalAttrs: {
>  
>    passthru.updateScript = nix-update-script { };
>  
> +  __structuredAttrs = true;
> +
>    meta = {
>      description = "Tunneling client for Pangolin";

Done. I'll need to see about how to test this on Darwin... If anyone reading this uses the pangolin stack from there, let me know!
