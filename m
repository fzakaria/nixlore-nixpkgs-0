From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vizaio: init at 0.6.1
Date: Tue, 08 Sep 2026 00:08:37 +0000
Message-ID: <550231.rc3953275342@nixpkgs.nixlore.dev>
In-Reply-To: <550231.patch.12e92179e9fb@nixpkgs.nixlore.dev>
References: <550231@nixpkgs.nixlore.dev> <550231.patch.12e92179e9fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550231#discussion_r3953275342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vizaio/default.nix b/pkgs/development/python-modules/vizaio/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "vizaio";
> +  version = "0.6.1";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.12";
> +

```suggestion
```
