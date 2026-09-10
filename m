From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2026.8.6 -> 2026.9.3
Date: Thu, 10 Sep 2026 20:11:20 +0000
Message-ID: <561305.rc3983071491@nixpkgs.nixlore.dev>
In-Reply-To: <561305.patch.52148269fa43@nixpkgs.nixlore.dev>
References: <561305@nixpkgs.nixlore.dev> <561305.patch.52148269fa43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561305#discussion_r3983071491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
> @@ -14,24 +15,38 @@
> [...]
> -    hash = "sha256-dm+cIb6i+npYSIUfxaEi3ohumeT9lXXlQwYREndwZFE=";
> +    hash = "sha256-o61fIIVKJrZd36O3sc1O9lEEoHMPH1sryasLXNckLWQ=";
>    };
>  
> -  cargoHash = "sha256-VzRNo2fa4n4oOw27itjFebKpIhSdm8UmI/xdBBJIh9g=";
> +  cargoHash = "sha256-22i9pURiN3CGgFRmG4VptpdR1MIryd3sCxtxOx9SMZA=";
> +
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [

```suggestion
  patches = [
```
we want to notice on linux if the patch applies or not with eg. the next update
