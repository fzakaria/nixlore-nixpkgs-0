From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frp: Security fix for CVE-2026-110619
Date: Sat, 24 Oct 2026 23:38:56 +0000
Message-ID: <576034.rc4368955566@nixpkgs.nixlore.dev>
In-Reply-To: <576034.patch.9c064c92e151@nixpkgs.nixlore.dev>
References: <576034@nixpkgs.nixlore.dev> <576034.patch.9c064c92e151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576034#discussion_r4368955566
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frp/package.nix b/pkgs/by-name/fr/frp/package.nix
> @@ -22,6 +22,10 @@ buildGoModule (finalAttrs: {
>  
>    doCheck = false;
>  
> +  patches = [
> +    ./apply-middleware-pprof-path.patch

```suggestion
		# stopgap solution for CVE-2026-110619
    ./apply-middleware-pprof-path.patch
```
