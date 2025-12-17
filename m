From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.granian: refresh tests' TLS certs
Date: Wed, 17 Dec 2025 10:36:47 +0000
Message-ID: <471477.rc2626512174@nixpkgs.nixlore.dev>
In-Reply-To: <471477.patch.24a82994c40a@nixpkgs.nixlore.dev>
References: <471477@nixpkgs.nixlore.dev> <471477.patch.24a82994c40a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471477#discussion_r2626512174
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
> @@ -34,6 +35,11 @@ buildPythonPackage rec {
>    # and allow the final application to make the allocator decision
>    # via LD_PRELOAD or similar.
>    patches = [
> +    (fetchurl {
> +      # Refresh expired TLS certificates for tests
> +      url = "${src.meta.homepage}/commit/189f1bed2effb4a8a9cba07b2c5004e599a6a890.patch";

```suggestion
      url = "https://github.com/emmett-framework/granian/commit/189f1bed2effb4a8a9cba07b2c5004e599a6a890.patch";
```
