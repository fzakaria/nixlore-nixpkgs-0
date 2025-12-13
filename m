From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] typ2docx: init at 0.8.0; python3Packages.{saxonche, pdfservices-sdk}: init
Date: Sat, 13 Dec 2025 16:35:38 +0000
Message-ID: <467150.rc2616401850@nixpkgs.nixlore.dev>
In-Reply-To: <467150.patch.324a174ea2dc@nixpkgs.nixlore.dev>
References: <467150@nixpkgs.nixlore.dev> <467150.patch.324a174ea2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467150#discussion_r2616401850
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfservices-sdk/default.nix b/pkgs/development/python-modules/pdfservices-sdk/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "pdfservices-sdk";
> +  version = "4.2.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "adobe";
> +    repo = "pdfservices-python-sdk";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
