From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.htpy: init 25.12.0
Date: Thu, 27 Nov 2025 19:18:24 +0000
Message-ID: <465708.rc2569818253@nixpkgs.nixlore.dev>
In-Reply-To: <465708.patch.ab246daf4616@nixpkgs.nixlore.dev>
References: <465708@nixpkgs.nixlore.dev> <465708.patch.ab246daf4616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465708#discussion_r2569818253
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/htpy/default.nix b/pkgs/development/python-modules/htpy/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "htpy";
> +  version = "25.10.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.10";

```suggestion
```
not necessary, these versions aren't packaged in Nixpkgs anymore
