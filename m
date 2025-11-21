From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-gnn: init at 1.0.3
Date: Fri, 21 Nov 2025 18:52:35 +0000
Message-ID: <439339.rc2550680492@nixpkgs.nixlore.dev>
In-Reply-To: <439339.patch.7314ccc3f25e@nixpkgs.nixlore.dev>
References: <439339@nixpkgs.nixlore.dev> <439339.patch.7314ccc3f25e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439339#discussion_r2550680492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-gnn/default.nix b/pkgs/development/python-modules/tensorflow-gnn/default.nix
> @@ -0,0 +1,199 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "tensorflow";
> +    repo = "gnn";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
