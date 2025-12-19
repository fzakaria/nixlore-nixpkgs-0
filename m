From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiosendspin: init at 1.1.4; python3Packages.aiovban: init at 0.6.2
Date: Fri, 19 Dec 2025 21:37:52 +0000
Message-ID: <472048.rc2636370331@nixpkgs.nixlore.dev>
In-Reply-To: <472048.patch.e2011db9054b@nixpkgs.nixlore.dev>
References: <472048@nixpkgs.nixlore.dev> <472048.patch.e2011db9054b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472048#discussion_r2636370331
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiovban/default.nix b/pkgs/development/python-modules/aiovban/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [
> +    "aiovban"
> +  ];
> +
> +  meta = {
> +    description = "";

```suggestion
    description = "Wrapper around the VBAN protocol";
```
unsure if this was intentional, but if not I just snagged this from the README
