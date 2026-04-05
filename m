From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] various: use installFonts hook
Date: Sun, 05 Apr 2026 20:55:48 +0000
Message-ID: <505780.rc3037345598@nixpkgs.nixlore.dev>
In-Reply-To: <505780.patch.eebb920112b1@nixpkgs.nixlore.dev>
References: <505780@nixpkgs.nixlore.dev> <505780.patch.eebb920112b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505780#discussion_r3037345598
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/behdad-fonts/package.nix b/pkgs/by-name/be/behdad-fonts/package.nix
> @@ -2,32 +2,27 @@
> [...]
>    pname = "behdad-fonts";
>    version = "0.0.3";
>  
>    src = fetchFromGitHub {
>      owner = "font-store";
>      repo = "BehdadFont";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
