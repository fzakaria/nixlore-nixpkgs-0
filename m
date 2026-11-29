From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstatgrab: fix license
Date: Sun, 29 Nov 2026 21:17:30 +0000
Message-ID: <595190.rc4733215909@nixpkgs.nixlore.dev>
In-Reply-To: <595190.patch.58697c8a76d7@nixpkgs.nixlore.dev>
References: <595190@nixpkgs.nixlore.dev> <595190.patch.58697c8a76d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595190#discussion_r4733215909
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libstatgrab/package.nix b/pkgs/by-name/li/libstatgrab/package.nix
> @@ -21,7 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://www.i-scream.org/libstatgrab/";
>      description = "Library that provides cross platforms access to statistics about the running system";
>      maintainers = [ ];
> -    license = lib.licenses.gpl2;
> +    license = [
> +      lib.licenses.lgpl2Plus

```suggestion
      lib.licenses.lgpl21Plus
```
e.g. https://github.com/libstatgrab/libstatgrab/blob/e0011c7cbb7662a945a3ce4912acae3e5cdd09c4/src/libstatgrab/cpu_stats.c#L12
