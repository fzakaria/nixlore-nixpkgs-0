From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfding: 1.5.1 -> 1.7.1
Date: Wed, 01 Apr 2026 09:42:18 +0000
Message-ID: <496164.rc3020968887@nixpkgs.nixlore.dev>
In-Reply-To: <496164.rc3020876728@nixpkgs.nixlore.dev>
References: <496164@nixpkgs.nixlore.dev> <496164.rc3020876728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496164#discussion_r3020968887
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfding/frontend.nix b/pkgs/by-name/pd/pdfding/frontend.nix
> @@ -28,18 +27,18 @@ let
> [...]
> +  version = "1.7.1";
>    src = fetchFromGitHub {
>      owner = "mrmn2";
>      repo = "PdfDing";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-PXkD+2k8/LmMWzZAj8qEK4mLoOKS4mDWcqe8AgoCdBU=";
> +    hash = "sha256-T3Y9eWwBVxGPISZ3EZndAR6mwsq4g67RRCPpoZPuh+0=";
>    };

I need to update the update script as well, let's merge it for now as it is a security fix. I will rework it later.
