From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infrahub: init at 1.11.0
Date: Mon, 21 Sep 2026 20:19:06 +0000
Message-ID: <558140.rc4066058757@nixpkgs.nixlore.dev>
In-Reply-To: <558140.patch.976c49ec6c9c@nixpkgs.nixlore.dev>
References: <558140@nixpkgs.nixlore.dev> <558140.patch.976c49ec6c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558140#discussion_r4066058757
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/infrahub/package.nix b/pkgs/by-name/in/infrahub/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +      runHook postInstall
> +    '';
> +  });
> +in
> +python3Packages.buildPythonPackage (finalAttrs: {
> +  pname = "infrahub-server";
> +  inherit version src;
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
