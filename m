From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppman: init at 0.5.9
Date: Wed, 23 Jul 2025 23:25:43 +0000
Message-ID: <426830.rc2226943274@nixpkgs.nixlore.dev>
In-Reply-To: <426830.patch.6b78cd27f2ec@nixpkgs.nixlore.dev>
References: <426830@nixpkgs.nixlore.dev> <426830.patch.6b78cd27f2ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426830#discussion_r2226943274
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppman/package.nix b/pkgs/by-name/cp/cppman/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pythonImportsCheck = [
> +    "cppman"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "C++ 98/11/14 manual pages for Linux/MacOS";

The description may be somewhat misleading as the package does not contain the manual pages themselves, but a fetcher / generator / viewer, which, as far as I can tell, is not even limited to Linux and Mac OS.

```suggestion
    description = "Terminal viewer for C++ 98/11/14 manual pages";
```
