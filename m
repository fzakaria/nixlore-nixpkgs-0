From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.nbpreview and dependencies: init
Date: Mon, 25 May 2026 15:50:05 +0000
Message-ID: <523294.rc3299008957@nixpkgs.nixlore.dev>
In-Reply-To: <523294.patch.bcdb39780253@nixpkgs.nixlore.dev>
References: <523294@nixpkgs.nixlore.dev> <523294.patch.bcdb39780253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523294#discussion_r3299008957
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/picharsso/default.nix b/pkgs/development/python-modules/picharsso/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "picharsso";
> +  version = "2.0.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-602LGh/mknh00CNi7rJDb4a/m0/uAswKx2not2HBJ28="; # TODO: replace

```suggestion
    hash = "sha256-602LGh/mknh00CNi7rJDb4a/m0/uAswKx2not2HBJ28=";
```
