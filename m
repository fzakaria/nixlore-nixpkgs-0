From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svix-cli: 0.21.1 -> 2.8.0
Date: Wed, 04 Nov 2026 05:55:21 +0000
Message-ID: <577757.rc4464133497@nixpkgs.nixlore.dev>
In-Reply-To: <577757.patch.e763202294d5@nixpkgs.nixlore.dev>
References: <577757@nixpkgs.nixlore.dev> <577757.patch.e763202294d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577757#discussion_r4464133497
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svix-cli/package.nix b/pkgs/by-name/sv/svix-cli/package.nix
> @@ -1,47 +1,41 @@
> [...]
> +  '';
>  
>    meta = {
> -    description = "CLI for interacting with the Svix API";
> -    homepage = "https://github.com/svix/svix-cli/";
> -    license = lib.licenses.gpl3;
> +    mainProgram = "svix";
> +    description = "A CLI for interacting with the Svix API";

```suggestion
    description = "CLI for interacting with the Svix API";
```
Note that our contributing guidance forbids starting `meta.description` with a definite or indefinite article.
https://github.com/NixOS/nixpkgs/blob/31e42a378942f2fc1988b2114c0c727ed18761b1/pkgs/README.md?plain=1#L499-L507
