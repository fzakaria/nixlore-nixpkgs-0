From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alcove: 1.4.1 -> 1.5.1
Date: Fri, 30 Jan 2026 15:36:05 +0000
Message-ID: <485362.rc2746838377@nixpkgs.nixlore.dev>
In-Reply-To: <485362.patch.4fe4da1f17f3@nixpkgs.nixlore.dev>
References: <485362@nixpkgs.nixlore.dev> <485362.patch.4fe4da1f17f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485362#discussion_r2746838377
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alcove/package.nix b/pkgs/by-name/al/alcove/package.nix
> @@ -8,11 +8,11 @@
> [...]
>    pname = "alcove";
> -  version = "1.4.1";
> +  version = "1.5.1";
>  
>    src = fetchurl {
>      url = "https://github.com/henrikruscon/alcove-releases/releases/download/${finalAttrs.version}/Alcove.zip";
> -    hash = "sha256-9SYqvJqLC4h4AcK/F86S7H15PiW+tcmaF83ILdc/ejE=";
> +    hash = "sha256:321c2d403b8328fe2f2cfbcec527bda58d96fff747a651e5bba62fc5fb3034e8";

Can you use the same hash format as before?

```suggestion
    hash = "sha256-MhwtQDuDKP4vLPvOxSe9pY2W//dHplHlu6YvxfswNOg=";
```
