From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ppf-datamatrix: init at 0.2
Date: Fri, 20 Mar 2026 09:23:39 +0000
Message-ID: <500933.rc2964747823@nixpkgs.nixlore.dev>
In-Reply-To: <500933.patch.e3dd0d17eaa4@nixpkgs.nixlore.dev>
References: <500933@nixpkgs.nixlore.dev> <500933.patch.e3dd0d17eaa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500933#discussion_r2964747823
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ppf-datamatrix/default.nix b/pkgs/development/python-modules/ppf-datamatrix/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "adrianschlatter";
> +    repo = "ppf.datamatrix";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-z4/igHWUvKdprk/wTPS9XwY+5tCYZfnx/cpvTo1op6o=";

```suggestion
    hash = "sha256-g6KTUUYDXUlFmV0Rg3Mp23huAb+j+LTWrvY8wuYB90g=";
```
