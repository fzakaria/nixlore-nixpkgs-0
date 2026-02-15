From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-cmake: init at 0.2.29
Date: Sun, 15 Feb 2026 20:19:09 +0000
Message-ID: <465626.rc2809906385@nixpkgs.nixlore.dev>
In-Reply-To: <465626.patch.cd0d669397a6@nixpkgs.nixlore.dev>
References: <465626@nixpkgs.nixlore.dev> <465626.patch.cd0d669397a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465626#discussion_r2809906385
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-cmake/default.nix b/pkgs/development/python-modules/colcon-cmake/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = {
> +    description = "An extension for colcon-core to support CMake projects.";
> +    homepage = "https://github.com/colcon/colcon-cmake";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ amronos ];
> +  };
> +}

This should look like this:
```sh
  meta = {
    description = "Extension for colcon-core to support CMake packages";
    homepage = "https://colcon.readthedocs.io/en/released/";
    downloadPage = "https://github.com/colcon/colcon-cmake";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ amronos ];
  };
}
```
