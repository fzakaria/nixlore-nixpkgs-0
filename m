From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Wed, 13 Aug 2025 03:56:32 +0000
Message-ID: <433247.rc2272006293@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.e639fdfb9b45@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.e639fdfb9b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2272006293
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lib3mf/default.nix b/pkgs/development/python-modules/lib3mf/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Python bindings to lib3mf";
> +    homepage = "https://github.com/3MFConsortium/lib3mf_python";
> +    license = licenses.bsd3;
> +    maintainers = with lib.maintainers; [ tnytown ];
> +  };

```suggestion
  meta = {
    description = "Python bindings to lib3mf";
    homepage = "https://github.com/3MFConsortium/lib3mf_python";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ tnytown ];
  };
```
