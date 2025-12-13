From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] typ2docx: init at 0.8.0; python3Packages.{saxonche, pdfservices-sdk}: init
Date: Sat, 13 Dec 2025 16:32:49 +0000
Message-ID: <467150.rc2616400466@nixpkgs.nixlore.dev>
In-Reply-To: <467150.patch.6c006d397dc2@nixpkgs.nixlore.dev>
References: <467150@nixpkgs.nixlore.dev> <467150.patch.6c006d397dc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467150#discussion_r2616400466
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typ2docx/package.nix b/pkgs/by-name/ty/typ2docx/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "typ2docx";
> +  version = "0.8.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "sghng";
> +    repo = pname;

```suggestion
    repo = "typ2docx";
```
https://github.com/NixOS/nixpkgs/issues/277994
