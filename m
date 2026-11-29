From: "kawayww" <kawayww@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tola: 0.8.1 -> 0.8.3
Date: Sun, 29 Nov 2026 04:54:20 +0000
Message-ID: <594681.rc4730083323@nixpkgs.nixlore.dev>
In-Reply-To: <594681.patch.d358869a35f0@nixpkgs.nixlore.dev>
References: <594681@nixpkgs.nixlore.dev> <594681.patch.d358869a35f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594681#discussion_r4730083323
X-GitHub-Login: kawayww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tola/package.nix b/pkgs/by-name/to/tola/package.nix
> @@ -26,24 +29,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ];
>  
>    buildInputs = [
> +    aws-lc
> +    libgit2
>      openssl

```suggestion
```
