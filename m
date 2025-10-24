From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove deprecated lib functions that had warning for more than 2 years
Date: Fri, 24 Oct 2025 08:12:47 +0000
Message-ID: <454377.rc2459265279@nixpkgs.nixlore.dev>
In-Reply-To: <454377.patch.dc7095a86e0e@nixpkgs.nixlore.dev>
References: <454377@nixpkgs.nixlore.dev> <454377.patch.dc7095a86e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454377#discussion_r2459265279
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -342,16 +342,32 @@
>  
>  ### Breaking changes {#sec-nixpkgs-release-25.11-lib-breaking}
>  
> +- `lib.literalExample` has been removed, use `lib.literalExpression` instead, or use `lib.literalMD` for a non-Nix description.
> +
> +- `lib.replaceChars` has been removed, it was a deprecated alias of `lib.replaceStrings`.
> +
> +- `lib.readPathsFromFile` has been removed, use a list instead

```suggestion
- `lib.readPathsFromFile` has been removed, use a list instead.
```
