From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: refactor python 3 packages
Date: Sun, 11 Jan 2026 15:37:03 +0000
Message-ID: <479056.rc2679748559@nixpkgs.nixlore.dev>
In-Reply-To: <479056.patch.2368fb78b1b0@nixpkgs.nixlore.dev>
References: <479056@nixpkgs.nixlore.dev> <479056.patch.2368fb78b1b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479056#discussion_r2679748559
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/accelergy/package.nix b/pkgs/by-name/ac/accelergy/package.nix
> @@ -30,6 +30,6 @@ python3Packages.buildPythonApplication {
>      description = "Architecture-level energy/area estimator for accelerator designs";
>      license = lib.licenses.mit;
>      homepage = "https://accelergy.mit.edu/";
> -    maintainers = with lib.maintainers; [ gdinh ];
> +    maintainers = [ lib.maintainers.gdinh ];

The `with lib.maintainers;` pattern is preferred when listing maintainers. Change to `maintainers = with lib.maintainers; [ gdinh ];` for consistency with Nixpkgs conventions.
```suggestion
    maintainers = with lib.maintainers; [ gdinh ];
```
