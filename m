From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.10.2 -> 0.11.0
Date: Mon, 27 Jul 2026 15:21:04 +0000
Message-ID: <546262.rc3658519257@nixpkgs.nixlore.dev>
In-Reply-To: <546262.rc3658278898@nixpkgs.nixlore.dev>
References: <546262@nixpkgs.nixlore.dev> <546262.rc3658278898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546262#discussion_r3658519257
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -149,20 +153,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>        pymysql
>        pypandoc
>        pypdf
>        python-dotenv
> -      python-jose
>        python-mimeparse
>        python-multipart
>        python-pptx

Added the Uvicorn standard optional dependencies.
