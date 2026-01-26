From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metacubexd : 1.192.0 -> 1.235.3
Date: Mon, 26 Jan 2026 08:52:10 +0000
Message-ID: <483894.rc2726781357@nixpkgs.nixlore.dev>
In-Reply-To: <483894.patch.c9b595bcb6df@nixpkgs.nixlore.dev>
References: <483894@nixpkgs.nixlore.dev> <483894.patch.c9b595bcb6df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483894#discussion_r2726781357
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metacubexd/package.nix b/pkgs/by-name/me/metacubexd/package.nix
> @@ -3,47 +3,50 @@
> [...]
> -    hash = "sha256-OZLwKckwiw0FPJYOLgj9bXEm6xq9SmDrDZNQhM0r7dc=";
> +    hash = "sha256-3CtXD8fG/JEK13VcovjckrtPLTQUltut1AOk2nufdCc=";
>    };
>  
>    nativeBuildInputs = [
>      pnpmConfigHook
> -    pnpm_9
> +    pnpm

Use `pnpm_10` instead.

https://github.com/NixOS/nixpkgs/blob/d6a9472a21dc28447a36d98ae74a32ae5d0f21f8/doc/languages-frameworks/javascript.section.md?plain=1#L365
