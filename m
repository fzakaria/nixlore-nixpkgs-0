From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliamp: build with same ldflags as project makefile
Date: Sat, 22 Aug 2026 22:30:50 +0000
Message-ID: <555123.rc3837169757@nixpkgs.nixlore.dev>
In-Reply-To: <555123.patch.3c20022a66f8@nixpkgs.nixlore.dev>
References: <555123@nixpkgs.nixlore.dev> <555123.patch.3c20022a66f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555123#discussion_r3837169757
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliamp/package.nix b/pkgs/by-name/cl/cliamp/package.nix
> @@ -27,6 +28,14 @@ buildGoModule (finalAttrs: {
>  
>    vendorHash = "sha256-KYjP6qEINdSlcDSEMKxMwDfXzuQPAQSe4oZh+o4PrFs=";
>  
> +  ldflags = [
> +    "-s"
> +    "-w"

`-s` implies `-w`

```suggestion
    "-s"
```
