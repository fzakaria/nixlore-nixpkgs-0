From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-mfcj995dw: init at 1.0.5-0
Date: Fri, 03 Oct 2025 00:21:37 +0000
Message-ID: <448098.rc2400441999@nixpkgs.nixlore.dev>
In-Reply-To: <448098.patch.c7a6cbb610ac@nixpkgs.nixlore.dev>
References: <448098@nixpkgs.nixlore.dev> <448098.patch.c7a6cbb610ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448098#discussion_r2400441999
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-mfcj995dw/package.nix b/pkgs/by-name/cu/cups-brother-mfcj995dw/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  coreutils,
> +  which,
> +  perl,
> +}:
> +let
> +  version = "1.0.5-0";
> +  model = "mfcj995dw";
> +  interpreter = "${pkgsi686Linux.stdenv.cc.libc}/lib/ld-linux.so.2";

```suggestion
  interpreter = bintools.dynamicLinker;
```
