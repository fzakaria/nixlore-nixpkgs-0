From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.formulas: init at 1.3.4
Date: Fri, 14 Aug 2026 15:03:01 +0000
Message-ID: <552348.rc3784880067@nixpkgs.nixlore.dev>
In-Reply-To: <552348.patch.3f59e8858f88@nixpkgs.nixlore.dev>
References: <552348@nixpkgs.nixlore.dev> <552348.patch.3f59e8858f88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552348#discussion_r3784880067
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/formulas/default.nix b/pkgs/development/python-modules/formulas/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +  sphinxcontrib-restbuilder,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "formulas";
> +  version = "1.3.4";
> +  pyproject = true;
> +

```suggestion
  __structuredAttrs = true;

```
