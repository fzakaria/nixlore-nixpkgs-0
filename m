From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] edukai, edusong, eduli: Update all language.moe.gov.tw fonts with latest versions and hashes, use installFonts hook
Date: Mon, 20 Apr 2026 09:03:24 +0000
Message-ID: <508543.rc3109466368@nixpkgs.nixlore.dev>
In-Reply-To: <508543.patch.cda37cbc2018@nixpkgs.nixlore.dev>
References: <508543@nixpkgs.nixlore.dev> <508543.patch.cda37cbc2018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508543#discussion_r3109466368
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edukai/package.nix b/pkgs/by-name/ed/edukai/package.nix
> @@ -2,32 +2,32 @@
> [...]
> -  version = "5.0";
> +  version = "5.1";
>  
>    src = fetchzip {
> -    url = "https://language.moe.gov.tw/001/Upload/Files/site_content/M0001/edukai-${version}.zip";
> -    sha256 = "sha256-3+w9n6GJQg9+HfHYukC7tlm4GVs8vEOO23hrLw6qjTY=";
> +    url = "https://language.moe.gov.tw/001/Upload/Files/site_content/M0001/edukai-${finalAttrs.version}.zip";
> +    sha256 = "sha256-B4TwTPX1dsq6rB4YunY6q2yx2OJhNhmn3an/dJwDPJc=";

How about taking this opportunity to move to `hash`?
```suggestion
    hash = "sha256-B4TwTPX1dsq6rB4YunY6q2yx2OJhNhmn3an/dJwDPJc=";
```
