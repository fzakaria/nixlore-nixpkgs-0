From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.luma-core: init at 2.5.1
Date: Sun, 03 Aug 2025 05:55:13 +0000
Message-ID: <430477.rc2249560034@nixpkgs.nixlore.dev>
In-Reply-To: <430477.patch.8b9255a3e085@nixpkgs.nixlore.dev>
References: <430477@nixpkgs.nixlore.dev> <430477.patch.8b9255a3e085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430477#discussion_r2249560034
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/luma-core/default.nix b/pkgs/development/python-modules/luma-core/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    inherit version;
> +    sha256 = "sha256-m4j76GiYnsRHfiEP4pk+d0p0Jdfeg3iBQQn5i+MsplM=";
> +  };
> +
> +  build-system = [ setuptools ];
> +  pyproject = true;
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
