From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tessen: update `meta.homepage`
Date: Sat, 09 Aug 2025 06:16:29 +0000
Message-ID: <432184.rc2264546743@nixpkgs.nixlore.dev>
In-Reply-To: <432184.patch.1df97d723e3f@nixpkgs.nixlore.dev>
References: <432184@nixpkgs.nixlore.dev> <432184.patch.1df97d723e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432184#discussion_r2264546743
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tessen/package.nix b/pkgs/by-name/te/tessen/package.nix
> @@ -55,7 +55,7 @@ stdenvNoCC.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> -    homepage = "https://sr.ht/~ayushnix/tessen";
> +    homepage = "https://github.com/ayushnix/tessen";

```suggestion
    homepage = "https://git.sr.ht/~ayushnix/tessen";
```
should be the only change
