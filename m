From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vazir-fonts: rename to vazirmatn and use installFonts hook
Date: Mon, 15 Jun 2026 13:25:56 +0000
Message-ID: <531957.rc3413804065@nixpkgs.nixlore.dev>
In-Reply-To: <531957.patch.f40fc1dd1c9c@nixpkgs.nixlore.dev>
References: <531957@nixpkgs.nixlore.dev> <531957.patch.f40fc1dd1c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531957#discussion_r3413804065
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vazirmatn/package.nix b/pkgs/by-name/va/vazirmatn/package.nix
> @@ -2,34 +2,35 @@
> [...]
>    version = "33.003";
>  
>    src = fetchFromGitHub {
>      owner = "rastikerdar";
> -    repo = "vazir-font";
> -    rev = "v${version}";
> +    repo = "vazirmatn";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
