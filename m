From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Wed, 13 Aug 2025 03:53:58 +0000
Message-ID: <433247.rc2272003608@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.7525696a1193@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.7525696a1193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2272003608
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trianglesolver/default.nix b/pkgs/development/python-modules/trianglesolver/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Finds all the sides and angles of a triangle, if you know some of the sides and/or angles.";
> +    homepage = "https://pypi.org/project/trianglesolver/";
> +    license = licenses.mit;
> +    maintainers = with lib.maintainers; [ tnytown ];
> +  };

```suggestion
  meta = {
    description = "Finds all the sides and angles of a triangle, if you know some of the sides and/or angles.";
    homepage = "https://pypi.org/project/trianglesolver/";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ tnytown ];
  };
```
