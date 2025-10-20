From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdsf: add shell completions
Date: Mon, 20 Oct 2025 14:56:19 +0000
Message-ID: <453880.rc2445271733@nixpkgs.nixlore.dev>
In-Reply-To: <453880.patch.3c7b8ac50796@nixpkgs.nixlore.dev>
References: <453880@nixpkgs.nixlore.dev> <453880.patch.3c7b8ac50796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453880#discussion_r2445271733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdsf/package.nix b/pkgs/by-name/md/mdsf/package.nix
> @@ -24,6 +25,17 @@ rustPlatform.buildRustPackage {
>    # many tests fail for various reasons of which most depend on the build sandbox
>    doCheck = false;
>  
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +  postInstall = ''

This should be gated behind an canExecute
