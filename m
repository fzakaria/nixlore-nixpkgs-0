From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: refactor icon theme derivations
Date: Wed, 27 Aug 2025 03:22:01 +0000
Message-ID: <433107.rc2302739898@nixpkgs.nixlore.dev>
In-Reply-To: <433107.r3158147534@nixpkgs.nixlore.dev>
References: <433107@nixpkgs.nixlore.dev> <433107.r3158147534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433107#discussion_r2302739898
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
> @@ -12,25 +12,28 @@
>  
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "gruvbox-plus-icons";
> -  version = "6.3.0";
> +  version = "6.2.0";

```suggestion
  version = "6.3.0";
```
