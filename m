From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.grimp: init at 3.12; import-linter: init at 2.5.2; maintainers: add sloschert
Date: Sun, 26 Oct 2025 20:15:46 +0000
Message-ID: <455958.rc2464093049@nixpkgs.nixlore.dev>
In-Reply-To: <455958.patch.1e5569bed071@nixpkgs.nixlore.dev>
References: <455958@nixpkgs.nixlore.dev> <455958.patch.1e5569bed071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455958#discussion_r2464093049
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/import-linter/package.nix b/pkgs/by-name/im/import-linter/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "import-linter";
> +  version = "2.5.2";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "import_linter";
> +    sha256 = "sha256-2PLcZDKXXMNe3EzAv88bgR8FUAs3fODD9icp1o9Gxpg=";

```suggestion
    hash = "sha256-2PLcZDKXXMNe3EzAv88bgR8FUAs3fODD9icp1o9Gxpg=";
```
the SRI format is already correct, no need to regenerate
