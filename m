From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weaver: 0.20.0 -> 0.21.2
Date: Wed, 11 Feb 2026 22:45:46 +0000
Message-ID: <487152.rc2795903389@nixpkgs.nixlore.dev>
In-Reply-To: <487152.patch.01fab05d9664@nixpkgs.nixlore.dev>
References: <487152@nixpkgs.nixlore.dev> <487152.patch.01fab05d9664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487152#discussion_r2795903389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weaver/package.nix b/pkgs/by-name/we/weaver/package.nix
> @@ -3,30 +3,69 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-4ezcHKXmEmnkRG6/Pt0ENUlkga7SesMfI52txEH9ph0=";
> +  cargoHash = "sha256-EzY7OtgPDxT3g2ISV0VZTKa9kLqtKJZH4zT9v2xN/s8=";
> +
> +  postPatch = ''
> +    # Remove build.rs to build UI separately.
> +    rm -f build.rs

```suggestion
    rm build.rs
```
lets not collect dead code in the future
