From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] within: init at 1.1.4
Date: Tue, 21 Oct 2025 01:01:55 +0000
Message-ID: <450469.rc2446473263@nixpkgs.nixlore.dev>
In-Reply-To: <450469.patch.9822b4ff4b12@nixpkgs.nixlore.dev>
References: <450469@nixpkgs.nixlore.dev> <450469.patch.9822b4ff4b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450469#discussion_r2446473263
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/within/package.nix b/pkgs/by-name/wi/within/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  stdenv,
> +}:
> +let
> +  pname = "within";
> +  version = "1.1.4";
> +  homepage = "https://github.com/sjmulder/within";
> +in
> +stdenv.mkDerivation {

use `finalAttrs` pattern. otherwise lgtm

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

the bracket has to be closed below of course
