From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bittensor: init at 10.5.0
Date: Wed, 10 Jun 2026 02:02:52 +0000
Message-ID: <517497.rc3384992624@nixpkgs.nixlore.dev>
In-Reply-To: <517497.patch.13f7768d7ac4@nixpkgs.nixlore.dev>
References: <517497@nixpkgs.nixlore.dev> <517497.patch.13f7768d7ac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517497#discussion_r3384992624
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msgpack-numpy-opentensor/default.nix b/pkgs/development/python-modules/msgpack-numpy-opentensor/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchPypi {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-ITIywg4u/VKOyKmIK2Beith8/DW1ffz+/gXTOqqr5XQ=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
