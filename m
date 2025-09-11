From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.biocutils: init at 0.2.3
Date: Thu, 11 Sep 2025 16:46:27 +0000
Message-ID: <442031.rc2341736905@nixpkgs.nixlore.dev>
In-Reply-To: <442031.patch.935c9cc8793a@nixpkgs.nixlore.dev>
References: <442031@nixpkgs.nixlore.dev> <442031.patch.935c9cc8793a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442031#discussion_r2341736905
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biocutils/default.nix b/pkgs/development/python-modules/biocutils/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pythonImportsCheck = [ "biocutils" ];
> +
> +  meta = with lib; {
> +    description = "Miscellaneous utilities for BiocPy, mostly to mimic base functionality in R";
> +    homepage = "https://github.com/BiocPy/BiocUtils";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ b-rodrigues ];
> +  };

```suggestion
  meta = {
    description = "Miscellaneous utilities for BiocPy, mostly to mimic base functionality in R";
    homepage = "https://github.com/BiocPy/BiocUtils";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ b-rodrigues ];
  };
```
