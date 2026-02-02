From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vegafusion: init at 2.0.3
Date: Mon, 02 Feb 2026 00:07:24 +0000
Message-ID: <471473.rc2752150600@nixpkgs.nixlore.dev>
In-Reply-To: <471473.patch.3fd02ea2485c@nixpkgs.nixlore.dev>
References: <471473@nixpkgs.nixlore.dev> <471473.patch.3fd02ea2485c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471473#discussion_r2752150600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vegafusion/default.nix b/pkgs/development/python-modules/vegafusion/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +  pname = "vegafusion";
> +  version = "2.0.3";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "hex-inc";
> +    repo = "vegafusion";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
