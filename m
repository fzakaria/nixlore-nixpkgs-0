From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutter: apply patch to fix HDR with 50.4
Date: Sat, 15 Aug 2026 18:04:01 +0000
Message-ID: <552942.rc3789933395@nixpkgs.nixlore.dev>
In-Reply-To: <552942.patch.0638e1cb05cf@nixpkgs.nixlore.dev>
References: <552942@nixpkgs.nixlore.dev> <552942.patch.0638e1cb05cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552942#discussion_r3789933395
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
> @@ -184,6 +185,17 @@ stdenv.mkDerivation (finalAttrs: {
>      ]))
>    ];
>  
> +  patches = [
> +    # Fix HDR courrption by reverting this commit. See:

```suggestion
    # Fix HDR corruption by reverting this commit. See:
```
