From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpmalloc: init at 1.4.5
Date: Sat, 11 Oct 2025 21:46:04 +0000
Message-ID: <451140.rc2423149161@nixpkgs.nixlore.dev>
In-Reply-To: <451140.patch.87c4c3a94b5e@nixpkgs.nixlore.dev>
References: <451140@nixpkgs.nixlore.dev> <451140.patch.87c4c3a94b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451140#discussion_r2423149161
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpmalloc/package.nix b/pkgs/by-name/rp/rpmalloc/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    description = "lock free thread caching 16-byte aligned memory allocator";
> +    homepage = "https://github.com/mjansson/rpmalloc";
> +    changelog = "https://github.com/mjansson/rpmalloc/releases/tag/${finalAttrs.version}";
> +    license = with lib.licenses; [
> +      bsd0 # or
> +      unlicense
> +    ];
> +    maintainer = [ lib.maintainers.RossSmyth ];

```suggestion
    maintainers = with lib.maintainers; [ RossSmyth ];
```
