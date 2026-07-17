From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stopit: fix build
Date: Fri, 17 Jul 2026 01:16:38 +0000
Message-ID: <541858.rc3599768303@nixpkgs.nixlore.dev>
In-Reply-To: <541858.rc3587744176@nixpkgs.nixlore.dev>
References: <541858@nixpkgs.nixlore.dev> <541858.rc3587744176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541858#discussion_r3599768303
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stopit/default.nix b/pkgs/development/python-modules/stopit/default.nix
> @@ -6,29 +6,36 @@
> [...]
> -  propagatedBuildInputs = [
> +  build-system = [
>      setuptools # for pkg_resources
>    ];
>  
> +  patches = [
> +    # https://github.com/glenfant/stopit/pull/34
> +    ./import_lib.patch

They do not.
