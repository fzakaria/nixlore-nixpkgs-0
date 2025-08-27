From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: refactor icon theme derivations
Date: Wed, 27 Aug 2025 03:22:15 +0000
Message-ID: <433107.rc2302740127@nixpkgs.nixlore.dev>
In-Reply-To: <433107.r3158147534@nixpkgs.nixlore.dev>
References: <433107@nixpkgs.nixlore.dev> <433107.r3158147534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433107#discussion_r2302740127
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
> @@ -12,25 +12,28 @@
> [...]
> +  version = "6.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "SylEleuth";
>      repo = "gruvbox-plus-icon-pack";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-4UJOiDdw5BxtOjLQjCpkQnUwQRs49GZTShpcElWjAU8=";
> +    hash = "sha256-MCof2CFQfh/ChFNlsxw9BmrFf1A804HzWoHJdNsrW74=";

```suggestion
    hash = "sha256-4UJOiDdw5BxtOjLQjCpkQnUwQRs49GZTShpcElWjAU8=";
```
