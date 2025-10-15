From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaak: 2025.1.2 -> 2025.6.1
Date: Wed, 15 Oct 2025 14:41:51 +0000
Message-ID: <452278.rc2432845349@nixpkgs.nixlore.dev>
In-Reply-To: <452278.patch.2cbdeaade8dc@nixpkgs.nixlore.dev>
References: <452278@nixpkgs.nixlore.dev> <452278.patch.2cbdeaade8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452278#discussion_r2432845349
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -95,13 +106,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    # Permission denied (os error 13)
>    # write to src-tauri/vendored/protoc/include
>    doCheck = false;
>  
>    preInstall = "pushd src-tauri";
>  
> -  postInstall = "popd";
> +  postInstall =

Borrowed from #424876, @dibenzepin if  you want me to remove it or cherry-pick your commit I can do that
