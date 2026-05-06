From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.1
Date: Wed, 06 May 2026 23:20:50 +0000
Message-ID: <510770.rc3198089710@nixpkgs.nixlore.dev>
In-Reply-To: <510770.patch.0078fbb89d6d@nixpkgs.nixlore.dev>
References: <510770@nixpkgs.nixlore.dev> <510770.patch.0078fbb89d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510770#discussion_r3198089710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inventree/default.nix b/pkgs/development/python-modules/inventree/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildPythonPackage (finalAttrs: {
> +  pname = "inventree";
> +  version = "0.19.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit (finalAttrs) pname version;
> +

```suggestion
```
