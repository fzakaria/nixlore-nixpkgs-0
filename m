From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ppf-datamatrix: init at 0.2
Date: Wed, 18 Mar 2026 15:53:08 +0000
Message-ID: <500933.rc2954473412@nixpkgs.nixlore.dev>
In-Reply-To: <500933.patch.e3dd0d17eaa4@nixpkgs.nixlore.dev>
References: <500933@nixpkgs.nixlore.dev> <500933.patch.e3dd0d17eaa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500933#discussion_r2954473412
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ppf-datamatrix/default.nix b/pkgs/development/python-modules/ppf-datamatrix/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "0.2";
> +
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "adrianschlatter";
> +    repo = "ppf.datamatrix";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
