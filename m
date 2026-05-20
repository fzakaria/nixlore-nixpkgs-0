From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: Add missing datasets dependency for local "transformers" text-to-speech (TTS)
Date: Wed, 20 May 2026 16:05:09 +0000
Message-ID: <509699.rc3275396452@nixpkgs.nixlore.dev>
In-Reply-To: <509699.patch.b13c4240604d@nixpkgs.nixlore.dev>
References: <509699@nixpkgs.nixlore.dev> <509699.patch.b13c4240604d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509699#discussion_r3275396452
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -110,6 +110,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>        chardet
>        chromadb
>        cryptography
> +      datasets_3

This is not allowed according to the manual.
Use `overrideScope` instead.
