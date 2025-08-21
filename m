From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fio-plot: 1.1.16
Date: Thu, 21 Aug 2025 09:13:53 +0000
Message-ID: <435004.rc2290430378@nixpkgs.nixlore.dev>
In-Reply-To: <435004.patch.3c20fe3b7352@nixpkgs.nixlore.dev>
References: <435004@nixpkgs.nixlore.dev> <435004.patch.3c20fe3b7352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435004#discussion_r2290430378
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyan3/default.nix b/pkgs/development/python-modules/pyan3/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  nativeBuildInputs = [ jinja2 ];
> +
> +  pythonImportsCheck = [ "pyan" ];
> +
> +  meta = {
> +    description = "Static call graph generator. The official Python 3 version.";

```suggestion
    description = "Static call graph generator";
```
Be short, just one sentence
Not end with a period
https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
