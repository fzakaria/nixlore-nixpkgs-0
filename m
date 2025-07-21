From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dmsuite: init at 0.3.0
Date: Mon, 21 Jul 2025 10:35:45 +0000
Message-ID: <426180.rc2218790894@nixpkgs.nixlore.dev>
In-Reply-To: <426180.patch.126b37d7a379@nixpkgs.nixlore.dev>
References: <426180@nixpkgs.nixlore.dev> <426180.patch.126b37d7a379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426180#discussion_r2218790894
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dmsuite/default.nix b/pkgs/development/python-modules/dmsuite/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  pythonImportsCheck = [ "dmsuite" ];
> +
> +  meta = {
> +    description = "Scientific library providing a collection of spectral collocation differentiation matrices";
> +    homepage = "https://github.com/labrosse/dmsuite";
> +    changelog = "https://github.com/labrosse/dmsuite/releases/tag/v${version}";
> +    license = lib.licenses.gpl2;

```suggestion
    license = lib.licenses.gpl2Only;
```

https://github.com/labrosse/dmsuite/blob/fb263d1902b0709fcf069fd2af0d4e5876f5e6ce/pyproject.toml#L18
