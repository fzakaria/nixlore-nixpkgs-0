From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Wed, 13 Aug 2025 03:55:24 +0000
Message-ID: <433247.rc2272005208@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.d1f57dbdfbe6@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.d1f57dbdfbe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2272005208
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ocpsvg/default.nix b/pkgs/development/python-modules/ocpsvg/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Translator between OCP and svgelements";
> +    homepage = "https://github.com/3MFConsortium/lib3mf_python";
> +    license = licenses.asl20;
> +    maintainers = with lib.maintainers; [ tnytown ];
> +  };

```suggestion
  meta = {
    description = "Translator between OCP and svgelements";
    homepage = "https://github.com/3MFConsortium/lib3mf_python";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ tnytown ];
  };
```
