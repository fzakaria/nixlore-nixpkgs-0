From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlMinimal: apply paused HTTP/2 transfer fix
Date: Mon, 03 Nov 2025 16:06:48 +0000
Message-ID: <458142.rc2487030051@nixpkgs.nixlore.dev>
In-Reply-To: <458142.patch.5aadca9efb93@nixpkgs.nixlore.dev>
References: <458142@nixpkgs.nixlore.dev> <458142.patch.5aadca9efb93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458142#discussion_r2487030051
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
> @@ -98,6 +98,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-QMjN28tsxiUcA96kI6Ryps6kA3vmVLpc9d7G6y0i/x0=";
>    };
>  
> +  patches = [
> +    # Bug introduced in 8.15.0 https://github.com/curl/curl/issues/19334 Paused

```suggestion
    # Bug introduced in 8.16.0 https://github.com/curl/curl/issues/19334 Paused
```
typo?
