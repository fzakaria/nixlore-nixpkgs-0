From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] function-runner: 9.0.0 -> 9.1.2
Date: Sun, 10 May 2026 15:04:48 +0000
Message-ID: <517386.rc3215040934@nixpkgs.nixlore.dev>
In-Reply-To: <517386.patch.5a6945caae15@nixpkgs.nixlore.dev>
References: <517386@nixpkgs.nixlore.dev> <517386.patch.5a6945caae15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517386#discussion_r3215040934
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/function-runner/package.nix b/pkgs/by-name/fu/function-runner/package.nix
> @@ -2,20 +2,42 @@
> [...]
>  }:
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "function-runner";
> -  version = "9.0.0";
> +  version = "9.1.2";
> +
> +  __structuredAttrs = true;

```suggestion
  __structuredAttrs = true;
  strictDeps = true;
```
(optional) If you are already at it.
