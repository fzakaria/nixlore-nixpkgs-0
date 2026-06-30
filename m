From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: 1.11.1 -> 1.11.1-unstable-2026-06-30
Date: Tue, 30 Jun 2026 15:08:21 +0000
Message-ID: <537075.rc3499795254@nixpkgs.nixlore.dev>
In-Reply-To: <537075.patch.0a7001f10724@nixpkgs.nixlore.dev>
References: <537075@nixpkgs.nixlore.dev> <537075.patch.0a7001f10724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537075#discussion_r3499795254
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libssh2/package.nix b/pkgs/by-name/li/libssh2/package.nix
> @@ -14,30 +14,18 @@
>    vlc,
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation {
>    pname = "libssh2";
> -  version = "1.11.1";
> +  version = "1.11.1-1";

```suggestion
  version = "1.11.1-unstable-2026-06-30";
```
Following the description in `pkgs/README.md`
