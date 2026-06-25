From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2026.5.0 -> 2026.6.0, migrated to finalAttrs
Date: Thu, 25 Jun 2026 22:42:42 +0000
Message-ID: <535399.rc3478108822@nixpkgs.nixlore.dev>
In-Reply-To: <535399.patch.63ba3230afaf@nixpkgs.nixlore.dev>
References: <535399@nixpkgs.nixlore.dev> <535399.patch.63ba3230afaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535399#discussion_r3478108822
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -20,20 +20,15 @@
> [...]
> +  version = "2026.6.0";
>  
>    src = fetchFromGitHub {
>      owner = "bitwarden";
>      repo = "clients";
> -    rev = "desktop-v${version}";
> -    hash = "sha256-R00wt5W4kKmFIODEaGoUqDwfGyHH/2PpiRaC8Gq3d88=";
> +    rev = "desktop-v${finalAttrs.version}";

```suggestion
    tag = "desktop-v${finalAttrs.version}";
```
