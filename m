From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viddy: use system sqlite
Date: Mon, 09 Nov 2026 14:09:58 +0000
Message-ID: <585402.rc4513629604@nixpkgs.nixlore.dev>
In-Reply-To: <585402.patch.7971cbbdb3fe@nixpkgs.nixlore.dev>
References: <585402@nixpkgs.nixlore.dev> <585402.patch.7971cbbdb3fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585402#discussion_r4513629604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/viddy/package.nix b/pkgs/by-name/vi/viddy/package.nix
> @@ -18,6 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-P+TtxV2kuHeBHr8GQeJ0VWPkjimfcAtBUFt0z79ML6A=";
>  
> +  nativeBuildInputs = [ pkg-config ];
> +

```suggestion
```
For me that even works without this
