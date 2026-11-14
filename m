From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mac-fdisk: vendor patches & fix build
Date: Sat, 14 Nov 2026 16:24:40 +0000
Message-ID: <588253.rc4574616691@nixpkgs.nixlore.dev>
In-Reply-To: <588253.patch.8141841a0b27@nixpkgs.nixlore.dev>
References: <588253@nixpkgs.nixlore.dev> <588253.patch.8141841a0b27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588253#discussion_r4574616691
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mac-fdisk/package.nix b/pkgs/by-name/ma/mac-fdisk/package.nix
> @@ -16,61 +15,29 @@ stdenv.mkDerivation {
>    };
>  
>    patches = [
> +    # patches from https://git.adelielinux.org/adelie/packages/-/tree/current/user/mac-fdisk

Maybe a note about why we can't `fetch*` them from there?

```suggestion
    # patches from https://git.adelielinux.org/adelie/packages/-/tree/current/user/mac-fdisk, fetchers get rejected with HTTP 429
```
