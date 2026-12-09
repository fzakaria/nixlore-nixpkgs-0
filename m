From: "Max-42" <Max-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jinja2-cli: add jonasfranke to maintainers
Date: Wed, 09 Dec 2026 20:50:07 +0000
Message-ID: <599798.rc4863435449@nixpkgs.nixlore.dev>
In-Reply-To: <599798.patch.9bb0f098cd19@nixpkgs.nixlore.dev>
References: <599798@nixpkgs.nixlore.dev> <599798.patch.9bb0f098cd19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599798#discussion_r4863435449
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209205007.dx7ErR2y0xmp-DkgCs-PfQKbN4dMj8ewppPk-d8e1oU@z>

> diff --git a/pkgs/by-name/ji/jinja2-cli/package.nix b/pkgs/by-name/ji/jinja2-cli/package.nix
> @@ -13,26 +14,31 @@
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "jinja2-cli";
> -  version = "0.8.2";
> +  version = "v1.0.1";

```suggestion
  version = "1.0.1";
```
I think due to backwards compatibility this is not allowed. See here:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md?plain=1#L472-L473
