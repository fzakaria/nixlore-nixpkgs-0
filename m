From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-go: 1.25 -> 1.26
Date: Thu, 15 Jan 2026 21:28:19 +0000
Message-ID: <480264.rc2696021770@nixpkgs.nixlore.dev>
In-Reply-To: <480264.patch.939356474779@nixpkgs.nixlore.dev>
References: <480264@nixpkgs.nixlore.dev> <480264.patch.939356474779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480264#discussion_r2696021770
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powerline-go/package.nix b/pkgs/by-name/po/powerline-go/package.nix
> @@ -4,25 +4,29 @@
> [...]
> +  version = "1.26";
>  
>    src = fetchFromGitHub {
>      owner = "justjanne";
>      repo = "powerline-go";
> -    rev = "v${version}";
> -    hash = "sha256-DLw/6jnJo0IAh0/Y21mfCLP4GgTFlUGvuwyWJwhzYFU=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
