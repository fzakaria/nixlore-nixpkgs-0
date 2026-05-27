From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mprocs: 0.9.2 -> 0.9.3
Date: Wed, 27 May 2026 08:43:14 +0000
Message-ID: <524660.rc3309609960@nixpkgs.nixlore.dev>
In-Reply-To: <524660.patch.4fbc4604f8d2@nixpkgs.nixlore.dev>
References: <524660@nixpkgs.nixlore.dev> <524660.patch.4fbc4604f8d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524660#discussion_r3309609960
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mprocs/package.nix b/pkgs/by-name/mp/mprocs/package.nix
> @@ -8,16 +8,16 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "mprocs";
> -  version = "0.9.2";
> +  version = "0.9.3";

```suggestion
  version = "0.9.3";
  __structuredAttrs = true;
```
We try to enable that everywhere now.
