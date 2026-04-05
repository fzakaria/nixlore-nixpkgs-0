From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshell: init at 0.0.22
Date: Sun, 05 Apr 2026 20:46:31 +0000
Message-ID: <506365.rc3037336053@nixpkgs.nixlore.dev>
In-Reply-To: <506365.patch.b5f7266a31bf@nixpkgs.nixlore.dev>
References: <506365@nixpkgs.nixlore.dev> <506365.patch.b5f7266a31bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506365#discussion_r3037336053
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    hash = "sha256-98wmBhj1Bqkod9DWh4qhkT3287c56ZKRDf/Z3QCYf4Q=";
> +  };
> +
> +  cargoHash = "sha256-lzS8V8e+wMX8KUfgrftNLdbyivoj0wtRWOThBRS1IdM=";
> +
> +  nativeCheckInputs = [
> +    cacert
> +    git

```suggestion
    gitMinimal
```
