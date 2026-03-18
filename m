From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-moneyed: init at 3.0
Date: Wed, 18 Mar 2026 13:28:17 +0000
Message-ID: <500647.rc2953447012@nixpkgs.nixlore.dev>
In-Reply-To: <500647.patch.1dfc6e226fee@nixpkgs.nixlore.dev>
References: <500647@nixpkgs.nixlore.dev> <500647.patch.1dfc6e226fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500647#discussion_r2953447012
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-moneyed/default.nix b/pkgs/development/python-modules/py-moneyed/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "py-moneyed";
> +    repo = "py-moneyed";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-k0ZbLwog6TYxKDLZV7eH1Br8buMPfpOkgp+pMN/qdB8=";

```suggestion
    hash = "sha256-k0ZbLwog6TYxKDLZV7eH1Br8buMPfpOkgp+pMN/qdB8=";
```
