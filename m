From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manga-cli: unstable-2022-04-11 -> unstable-2022-02-08
Date: Sat, 26 Sep 2026 22:07:18 +0000
Message-ID: <472789.rc4112969699@nixpkgs.nixlore.dev>
In-Reply-To: <472789.patch.06286a98e4c3@nixpkgs.nixlore.dev>
References: <472789@nixpkgs.nixlore.dev> <472789.patch.06286a98e4c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472789#discussion_r4112969699
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manga-cli/package.nix b/pkgs/by-name/ma/manga-cli/package.nix
> @@ -9,13 +9,13 @@
>  
>  stdenvNoCC.mkDerivation {
>    pname = "manga-cli";
> -  version = "unstable-2022-04-11";
> +  version = "unstable-2022-02-08";

```suggestion
  version = "0-unstable-2022-02-08";
```
See #541820
