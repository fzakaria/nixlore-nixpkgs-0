From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: use standard-pkg-resources
Date: Thu, 30 Jul 2026 22:12:04 +0000
Message-ID: <546761.rc3686596964@nixpkgs.nixlore.dev>
In-Reply-To: <546761.patch.e809914026b3@nixpkgs.nixlore.dev>
References: <546761@nixpkgs.nixlore.dev> <546761.patch.e809914026b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546761#discussion_r3686596964
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/standard-pkg-resources/default.nix b/pkgs/development/python-modules/standard-pkg-resources/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  pyproject = true;
> +  src = fetchFromGitHub {
> +    owner = "stephenfin";
> +    repo = "standard-pkg_resources";
> +    tag = "v${version}";
> +    hash = "sha256-MdibVeBssPa/kiNAw7f4jTl4Y6JKFnDLshvrc/cFWXw=";
> +  };
> +  build-system = [

```suggestion
  };

  build-system = [
```
