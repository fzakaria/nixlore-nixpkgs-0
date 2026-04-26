From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add missing meta.homepage with source git repository
Date: Sun, 26 Apr 2026 02:27:54 +0000
Message-ID: <512901.rc3142876139@nixpkgs.nixlore.dev>
In-Reply-To: <512901@nixpkgs.nixlore.dev>
References: <512901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512901#discussion_r3142876139
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leocad/package.nix b/pkgs/by-name/le/leocad/package.nix
> @@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
>      updateScript = nix-update-script { };
>    };
>  
> -  passthru = {
> +  meta = {

OMG.
Please move it to another pr :)
