From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: add types json from pkgs.formats
Date: Fri, 16 Jan 2026 15:04:39 +0000
Message-ID: <470842.rc2698866524@nixpkgs.nixlore.dev>
In-Reply-To: <470842.patch.c988f82f7a5f@nixpkgs.nixlore.dev>
References: <470842@nixpkgs.nixlore.dev> <470842.patch.c988f82f7a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470842#discussion_r2698866524
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1436,6 +1436,45 @@ let
> [...]
> +        - typeName: String describing the format (e.g. "JSON", "YAML", "XML")
> +        - nullable: Whether the structured value type allows `null` values.
> +
> +        Returns a type suitable for structured data formats that supports:
> +        - Basic types: boolean, integer, float, string, path
> +        - Complex types: attribute sets and lists
> +      */
> +      mkStructuredType =

As discussed

```suggestion
      serializableValueWith =
```
