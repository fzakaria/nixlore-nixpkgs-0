From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: switch to nodejs-slim
Date: Wed, 03 Jun 2026 09:25:16 +0000
Message-ID: <514575.rc3347340028@nixpkgs.nixlore.dev>
In-Reply-To: <514575.r4417112972@nixpkgs.nixlore.dev>
References: <514575@nixpkgs.nixlore.dev> <514575.r4417112972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514575#discussion_r3347340028
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebrowser/package.nix b/pkgs/by-name/fi/filebrowser/package.nix
> @@ -27,7 +27,10 @@ let
>  
>      sourceRoot = "${src.name}/frontend";
>  
> -    nativeBuildInputs = [ pnpm_10 ];
> +    nativeBuildInputs = [
> +      pnpm_10
> +      nodejs_24
> +    ];

I don't think it's needed either.

```suggestion
    nativeBuildInputs = [ pnpm_10 ];
```
