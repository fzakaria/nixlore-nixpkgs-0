From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hayabusa: unstable-2023-11-29 -> 0.3.6
Date: Tue, 22 Jul 2025 14:44:55 +0000
Message-ID: <427407.rc2222785819@nixpkgs.nixlore.dev>
In-Reply-To: <427407.patch.a8a617df8681@nixpkgs.nixlore.dev>
References: <427407@nixpkgs.nixlore.dev> <427407.patch.a8a617df8681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427407#discussion_r2222785819
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa/package.nix b/pkgs/by-name/ha/hayabusa/package.nix
> @@ -33,12 +33,12 @@ rustPlatform.buildRustPackage {
>    ];
>  
>    postPatch = ''
> -    substituteInPlace src/daemon/hayabusa.service \
> +    substituteInPlace distribution/hayabusa.service \
>        --replace "/usr/local" "$out"

```suggestion
      --replace-fail "/usr/local" "$out"
```
