From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel-language-server: init at 0-unstable-2026-01-15
Date: Fri, 09 Jan 2026 12:24:26 +0000
Message-ID: <452978.rc2676003931@nixpkgs.nixlore.dev>
In-Reply-To: <452978.patch.3dd13a7e2956@nixpkgs.nixlore.dev>
References: <452978@nixpkgs.nixlore.dev> <452978.patch.3dd13a7e2956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452978#discussion_r2676003931
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
> @@ -104,15 +114,31 @@ rustPlatform.buildRustPackage {
> [...]
> +      if includeIntepreter then
> +        "Embedded scheme interpreter in Rust"
> +      else if includeLSP then
> +        "Steel language server"
> +      else if includeForge then
> +        "Package manager for Steel"
> +      else
> +        "Cargo plugin to build dylib for steel";

```suggestion
      else
        "Package manager for Steel"
```
