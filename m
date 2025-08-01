From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.arro3-core: init at 0.5.1
Date: Fri, 01 Aug 2025 09:01:03 +0000
Message-ID: <429086.rc2247385301@nixpkgs.nixlore.dev>
In-Reply-To: <429086.patch.027f27575527@nixpkgs.nixlore.dev>
References: <429086@nixpkgs.nixlore.dev> <429086.patch.027f27575527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429086#discussion_r2247385301
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arro3-core/default.nix b/pkgs/development/python-modules/arro3-core/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  version = "0.5.1";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "kylebarron";
> +    repo = "arro3";
> +    tag = "py-v0.5.1";
> +    sha256 = "sha256-RTr+mf5slfxxvXp9cwPuy08AZUswPtIIRz+vngdg/k0=";

```suggestion
    hash = "sha256-RTr+mf5slfxxvXp9cwPuy08AZUswPtIIRz+vngdg/k0=";
```
