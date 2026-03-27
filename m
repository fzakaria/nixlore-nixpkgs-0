From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.8.10 -> 0.8.12
Date: Fri, 27 Mar 2026 04:45:23 +0000
Message-ID: <503761.rc2998937346@nixpkgs.nixlore.dev>
In-Reply-To: <503761.patch.1bb3ec813a65@nixpkgs.nixlore.dev>
References: <503761@nixpkgs.nixlore.dev> <503761.patch.1bb3ec813a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503761#discussion_r2998937346
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weaviate-client/default.nix b/pkgs/development/python-modules/weaviate-client/default.nix
> @@ -43,6 +43,7 @@ buildPythonPackage rec {
>      "httpx"
>      "validators"
>      "authlib"
> +    "protobuf"

A new optional dependencies has been introduced in 0.8.11: `unstructured`

Refer: https://github.com/open-webui/open-webui/compare/v0.8.10...v0.8.11#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711L166


And a new required dependency is introduced in 0.8.12: `beautifulsoup4`

https://github.com/open-webui/open-webui/compare/v0.8.11...v0.8.12#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711R83
