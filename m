From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.23.2 -> 1.28.0
Date: Thu, 26 Mar 2026 13:30:57 +0000
Message-ID: <501677.rc2994917590@nixpkgs.nixlore.dev>
In-Reply-To: <501677.patch.d9b7c69c3d23@nixpkgs.nixlore.dev>
References: <501677@nixpkgs.nixlore.dev> <501677.patch.d9b7c69c3d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501677#discussion_r2994917590
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
> @@ -47,8 +54,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ];
>  
>    nativeBuildInputs = [
> +    cmake
>      pkg-config
>      protobuf
> +    rustPlatform.bindgenHook

```suggestion
    rustPlatform.bindgenHook
    makeWrapper
```
