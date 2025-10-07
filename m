From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rlottie: build with meson
Date: Tue, 07 Oct 2025 15:34:15 +0000
Message-ID: <448814.rc2411060204@nixpkgs.nixlore.dev>
In-Reply-To: <448814.patch.ab01c588b514@nixpkgs.nixlore.dev>
References: <448814@nixpkgs.nixlore.dev> <448814.patch.ab01c588b514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448814#discussion_r2411060204
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rlottie/package.nix b/pkgs/by-name/rl/rlottie/package.nix
> @@ -3,40 +3,28 @@
> [...]
>    pkg-config,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "rlottie";
> -  version = "0.2";
> +  version = "0.2-unstable-20251001";

Sorry, abit tired… The timestamp also needs dashes.

```suggestion
  version = "0.2-unstable-2025-10-01";
```

(also, please squash 7444f2025709276780126051f560dd70495d4b54 and whatever commit id this change ends up being into 27a56d379455813baee069f3b7684e36c445af01)
