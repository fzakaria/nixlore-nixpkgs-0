From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: fix build
Date: Thu, 20 Nov 2025 07:59:17 +0000
Message-ID: <462889.rc2544751425@nixpkgs.nixlore.dev>
In-Reply-To: <462889.patch.d37882f2a0a9@nixpkgs.nixlore.dev>
References: <462889@nixpkgs.nixlore.dev> <462889.patch.d37882f2a0a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462889#discussion_r2544751425
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jami/package.nix b/pkgs/by-name/ja/jami/package.nix
> @@ -127,14 +127,14 @@ stdenv.mkDerivation rec {
>  
>    dhtnet = stdenv.mkDerivation {
>      pname = "dhtnet";
> -    version = "unstable-2025-09-15";
> +    version = "unstable-2025-11-15";

```diff
-    version = "unstable-2025-09-15";
+   version = "unstable-2025-11-10";
```
