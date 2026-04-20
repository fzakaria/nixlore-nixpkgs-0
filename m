From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-gonest: init at 0-unstable-2025-12-17
Date: Mon, 20 Apr 2026 09:45:01 +0000
Message-ID: <505796.rc3109716898@nixpkgs.nixlore.dev>
In-Reply-To: <505796.patch.eeea15fbf324@nixpkgs.nixlore.dev>
References: <505796@nixpkgs.nixlore.dev> <505796.patch.eeea15fbf324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505796#discussion_r3109716898
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-gonest/package.nix b/pkgs/by-name/gh/gh-gonest/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      --suffix PATH : ${lib.makeBinPath finalAttrs.buildInputs}
> +  '';
> +
> +  meta = {
> +    inherit (finalAttrs.src.meta) homepage;
> +    description = "GitHub CLI extension for cleaning up ghost notifications";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.me-and ];

```suggestion
    maintainers = [ lib.maintainers.me-and ];
    mainProgram = "gh-gonest";
```
(nit, feel free to disregard)
