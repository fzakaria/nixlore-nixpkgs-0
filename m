From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-commander-rs: 0.11.0 -> 1.0.1
Date: Fri, 20 Nov 2026 21:46:55 +0000
Message-ID: <591008.rc4648088820@nixpkgs.nixlore.dev>
In-Reply-To: <591008.patch.0856e3c139e7@nixpkgs.nixlore.dev>
References: <591008@nixpkgs.nixlore.dev> <591008.patch.0856e3c139e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591008#discussion_r4648088820
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-commander-rs/package.nix b/pkgs/by-name/ma/matrix-commander-rs/package.nix
> @@ -11,16 +11,16 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "matrix-commander-rs";
> -  version = "0.11.0";
> +  version = "1.0.1";

```suggestion
  version = "0.13.0";
```
