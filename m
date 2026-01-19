From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luciole: init at 2026-01-19
Date: Mon, 19 Jan 2026 11:50:24 +0000
Message-ID: <479390.rc2704442588@nixpkgs.nixlore.dev>
In-Reply-To: <479390.patch.4646904ff42c@nixpkgs.nixlore.dev>
References: <479390@nixpkgs.nixlore.dev> <479390.patch.4646904ff42c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479390#discussion_r2704442588
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luciole/package.nix b/pkgs/by-name/lu/luciole/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  meta = {
> +    homepage = "https://luciole-vision.com";
> +    description = "Sans-serif typeface optimized for visual impairment";
> +    longDescription = ''
> +      Luciole is a new typeface developed explicitly for visually impaired people.
> +    '';
> +    license = lib.licenses.cc-by-40;
> +    maintainers = [ lib.maintainers.AdrienCos ];

Not a hard requirement, but `with` is usually preferred for convenience when listing maintainers:


```suggestion
    maintainers = with lib.maintainers; [ AdrienCos ];
```
