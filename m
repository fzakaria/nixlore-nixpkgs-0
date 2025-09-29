From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoscope: 7.1.46-1r4685 -> 7.2.6.7136
Date: Mon, 29 Sep 2025 16:48:19 +0000
Message-ID: <446030.rc2388614287@nixpkgs.nixlore.dev>
In-Reply-To: <446030.patch.4d9b945334b5@nixpkgs.nixlore.dev>
References: <446030@nixpkgs.nixlore.dev> <446030.patch.4d9b945334b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446030#discussion_r2388614287
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picoscope/package.nix b/pkgs/by-name/pi/picoscope/package.nix
> @@ -1,154 +1,103 @@
> [...]
> -  gtk3-x11,
> -  callPackage,
> +  makeWrapper,
> +  openssl,
> +  patchelf,
> +  stdenv,
> +  systemdMinimal,
> +  tbb,

```suggestion
  onetbb,
```
https://github.com/NixOS/nixpkgs/pull/442977
