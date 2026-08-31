From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jrl-cmakemodules: 2.2.4 -> 2.3.0
Date: Mon, 31 Aug 2026 06:53:09 +0000
Message-ID: <551441.rc3892307543@nixpkgs.nixlore.dev>
In-Reply-To: <551441.patch.9fd9b12cdd47@nixpkgs.nixlore.dev>
References: <551441@nixpkgs.nixlore.dev> <551441.patch.9fd9b12cdd47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551441#discussion_r3892307543
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix b/pkgs/by-name/jr/jrl-cmakemodules-scripts/package.nix
> @@ -21,6 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>    ];
>  
>    nativeCheckInputs = [
> +    git

Any reason not to use `gitMinimal`?
