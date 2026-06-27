From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docling-parse: 5.0.0 -> 6.2.0
Date: Sat, 27 Jun 2026 00:14:54 +0000
Message-ID: <527148.rc3484697852@nixpkgs.nixlore.dev>
In-Reply-To: <527148.patch.41b5ab91f1b0@nixpkgs.nixlore.dev>
References: <527148@nixpkgs.nixlore.dev> <527148.patch.41b5ab91f1b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527148#discussion_r3484697852
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
> @@ -92,18 +97,15 @@ buildPythonPackage rec {
> [...]
>    meta = {
> -    changelog = "https://github.com/DS4SD/docling-parse/blob/${src.tag}/CHANGELOG.md";
> +    changelog = "https://github.com/docling-project/docling-parse/blob/${finalAttrs.src.tag}/CHANGELOG.md";
>      description = "Simple package to extract text with coordinates from programmatic PDFs";
> -    homepage = "https://github.com/DS4SD/docling-parse";
> +    homepage = "https://github.com/docling-project/docling-parse";
>      license = lib.licenses.mit;
>      maintainers = [ ];

Want to add yourself?
