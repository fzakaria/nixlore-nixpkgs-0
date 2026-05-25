From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.nbpreview and dependencies: init
Date: Mon, 25 May 2026 15:50:46 +0000
Message-ID: <523294.rc3299011595@nixpkgs.nixlore.dev>
In-Reply-To: <523294.patch.0040618e37aa@nixpkgs.nixlore.dev>
References: <523294@nixpkgs.nixlore.dev> <523294.patch.0040618e37aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523294#discussion_r3299011595
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sty/default.nix b/pkgs/development/python-modules/sty/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "sty";
> +  version = "1.0.6";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-1D7Lcbe60LVtYiyyGdC+MDwW/LQUO4TRRl3tIuKbqgA="; # TODO: replace

```suggestion
    hash = "sha256-1D7Lcbe60LVtYiyyGdC+MDwW/LQUO4TRRl3tIuKbqgA=";
```
