From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.colorize-pinyin: init at 2.1.1
Date: Fri, 03 Oct 2025 17:10:04 +0000
Message-ID: <440688.rc2402691629@nixpkgs.nixlore.dev>
In-Reply-To: <440688.patch.df39ffcf5ca3@nixpkgs.nixlore.dev>
References: <440688@nixpkgs.nixlore.dev> <440688.patch.df39ffcf5ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440688#discussion_r2402691629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colorize-pinyin/default.nix b/pkgs/development/python-modules/colorize-pinyin/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +}:
> +buildPythonPackage rec {
> +  pname = "colorize_pinyin";
> +  version = "2.1.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
  pname = "colorize-pinyin";
  version = "2.1.1";
  pyproject = true;

  src = fetchPypi {
    pname = "colorize_pinyin";
    inherit version;
```
