From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.8.10 -> 0.8.12
Date: Sat, 28 Mar 2026 18:33:54 +0000
Message-ID: <503761.rc3005152482@nixpkgs.nixlore.dev>
In-Reply-To: <503761.rc2998937346@nixpkgs.nixlore.dev>
References: <503761@nixpkgs.nixlore.dev> <503761.rc2998937346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503761#discussion_r3005152482
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weaviate-client/default.nix b/pkgs/development/python-modules/weaviate-client/default.nix
> @@ -43,6 +43,7 @@ buildPythonPackage rec {
>      "httpx"
>      "validators"
>      "authlib"
> +    "protobuf"

[beautifulsoup4](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/open-webui/package.nix#L106) and [unstructured](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/open-webui/package.nix#L190) are already in the package.nix for open-webui, I think we're good here?
