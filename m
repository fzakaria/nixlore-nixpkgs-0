From: "Eschguy" <Eschguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mealie: 3.12.0 -> 3.16.0
Date: Mon, 13 Apr 2026 21:07:16 +0000
Message-ID: <509274.rc3075825245@nixpkgs.nixlore.dev>
In-Reply-To: <509274.patch.5ca7f3d9ee0f@nixpkgs.nixlore.dev>
References: <509274@nixpkgs.nixlore.dev> <509274.patch.5ca7f3d9ee0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509274#discussion_r3075825245
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -12,12 +12,12 @@
> [...]
> -  version = "3.12.0";
> +  version = "3.14.0";
>    src = fetchFromGitHub {
>      owner = "mealie-recipes";
>      repo = "mealie";
>      tag = "v${version}";
> -    hash = "sha256-HjXEoLrjmf4ZfBm6/7f5SJzH7nHSKiMOOMRVrYW0vKY=";
> +    hash = "sha256-uJmNTnhPZapearcjgzySSvkLGm17ZWyM56URMF1FqfQ=";

```suggestion
    hash = "sha256-C3t54qIhXCnLFzaQ5xQgs+DNzWsZbFXrHuS2AbLwgco=";
```
