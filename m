From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastcan: init at 0.5.0
Date: Tue, 16 Dec 2025 20:50:26 +0000
Message-ID: <471049.rc2624692744@nixpkgs.nixlore.dev>
In-Reply-To: <471049.patch.8f5e971eb2f3@nixpkgs.nixlore.dev>
References: <471049@nixpkgs.nixlore.dev> <471049.patch.8f5e971eb2f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471049#discussion_r2624692744
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastcan/default.nix b/pkgs/development/python-modules/fastcan/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  # dependencies
> +  scikit-learn,
> +
> +  # test
> +  pytestCheckHook,
> +}:
> +buildPythonPackage rec {

```suggestion

buildPythonPackage rec {
```
