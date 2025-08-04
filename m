From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gren: 0.6.1 -> 0.6.2
Date: Mon, 04 Aug 2025 20:41:27 +0000
Message-ID: <431013.rc2252541336@nixpkgs.nixlore.dev>
In-Reply-To: <431013.patch.6d49ba185f01@nixpkgs.nixlore.dev>
References: <431013@nixpkgs.nixlore.dev> <431013.patch.6d49ba185f01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431013#discussion_r2252541336
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gren/package.nix b/pkgs/by-name/gr/gren/package.nix
> @@ -51,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = {
> -    description = "Compiler for the Gren programming language";
> +    description = "A programming language for simple and correct applications";

```suggestion
    description = "Programming language for simple and correct applications";
```

The article should be dropped.
I know this is pretty arbitrary, but it is in the guidelines.
