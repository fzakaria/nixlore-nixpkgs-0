From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencc: 1.1.9 -> 1.2.0
Date: Fri, 06 Feb 2026 13:55:41 +0000
Message-ID: <485438.rc2774278362@nixpkgs.nixlore.dev>
In-Reply-To: <485438.patch.b6f6ffd57591@nixpkgs.nixlore.dev>
References: <485438@nixpkgs.nixlore.dev> <485438.patch.b6f6ffd57591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485438#discussion_r2774278362
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencc/package.nix b/pkgs/by-name/op/opencc/package.nix
> @@ -12,32 +12,15 @@
> [...]
> +  version = "1.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "BYVoid";
>      repo = "OpenCC";
>      rev = "ver.${finalAttrs.version}";
> -    sha256 = "sha256-JBTegQs9ALp4LdKKYMNp9GYEgqR9O8IkX6LqatvaTic=";
> +    sha256 = "sha256-T2bl4JVE04/64bLdBj5BB+2G09kDFyLnI+hx23h5q68=";

```suggestion
    hash = "sha256-T2bl4JVE04/64bLdBj5BB+2G09kDFyLnI+hx23h5q68=";
```
