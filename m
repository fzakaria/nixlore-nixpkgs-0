From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] botan3: 3.8.1 -> 3.9.0; python3Packages.botan3: init at 3.9.0
Date: Tue, 05 Aug 2025 18:11:24 +0000
Message-ID: <431175.rc2255011188@nixpkgs.nixlore.dev>
In-Reply-To: <431175.patch.3236cf2c58ea@nixpkgs.nixlore.dev>
References: <431175@nixpkgs.nixlore.dev> <431175.patch.3236cf2c58ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431175#discussion_r2255011188
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/botan3/default.nix b/pkgs/development/python-modules/botan3/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "botan3";
> +
> +  inherit (botan3) src version;
> +
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
