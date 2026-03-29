From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfposter: 0.8.1 -> 0.9.1
Date: Sun, 29 Mar 2026 15:42:14 +0000
Message-ID: <504658.rc3006370307@nixpkgs.nixlore.dev>
In-Reply-To: <504658.patch.c9d8364bfd32@nixpkgs.nixlore.dev>
References: <504658@nixpkgs.nixlore.dev> <504658.patch.c9d8364bfd32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504658#discussion_r3006370307
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfposter/package.nix b/pkgs/by-name/pd/pdfposter/package.nix
> @@ -3,42 +3,22 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
>    pname = "pdfposter";
> -  version = "0.8.1";
> +  version = "0.9.1";
>    format = "setuptools";
>  
> -  propagatedBuildInputs = [ pypdf2 ];
> +  propagatedBuildInputs = [ python3.pkgs.pypdf ];

```suggestion
  dependencies = [ python3.pkgs.pypdf ];
```
