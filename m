From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: migrate to by-name
Date: Mon, 11 May 2026 20:08:34 +0000
Message-ID: <517544.rc3221816667@nixpkgs.nixlore.dev>
In-Reply-To: <517544.patch.895ab9310bf5@nixpkgs.nixlore.dev>
References: <517544@nixpkgs.nixlore.dev> <517544.patch.895ab9310bf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517544#discussion_r3221816667
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cambrinary/package.nix b/pkgs/by-name/ca/cambrinary/package.nix
> @@ -19,11 +16,11 @@ buildPythonApplication {
> [...]
>  
> -  nativeBuildInputs = [
> +  nativeBuildInputs = with python3Packages; [
>      flit
>    ];
>  
> -  propagatedBuildInputs = [
> +  propagatedBuildInputs = with python3Packages; [

dependencies
