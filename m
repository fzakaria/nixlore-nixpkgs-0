From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenraw: set meta.platforms to lib.platforms.linux
Date: Wed, 07 Jan 2026 15:52:41 +0000
Message-ID: <477781.rc2669014333@nixpkgs.nixlore.dev>
In-Reply-To: <477781.patch.87b520e63638@nixpkgs.nixlore.dev>
References: <477781@nixpkgs.nixlore.dev> <477781.patch.87b520e63638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477781#discussion_r2669014333
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libopenraw/package.nix b/pkgs/by-name/li/libopenraw/package.nix
> @@ -51,6 +51,7 @@ stdenv.mkDerivation rec {
>      platforms = [
>        "x86_64-linux"
>        "aarch64-linux"
> +      "loongarch64-linux"
>      ];

I think we can move straight on to

```suggestion
    platforms = lib.platforms.linux;
```
