From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfding: 1.5.1 -> 1.7.1
Date: Wed, 01 Apr 2026 09:24:03 +0000
Message-ID: <496164.rc3020876728@nixpkgs.nixlore.dev>
In-Reply-To: <496164.patch.9e035fef4004@nixpkgs.nixlore.dev>
References: <496164@nixpkgs.nixlore.dev> <496164.patch.9e035fef4004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496164#discussion_r3020876728
X-GitHub-Login: eljamm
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

We could inherit these from the main package.
