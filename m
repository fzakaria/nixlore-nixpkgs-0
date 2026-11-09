From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udp2raw: fix runtime error
Date: Mon, 09 Nov 2026 19:58:37 +0000
Message-ID: <583005.rc4517317807@nixpkgs.nixlore.dev>
In-Reply-To: <583005.patch.1ebca8ecbbcb@nixpkgs.nixlore.dev>
References: <583005@nixpkgs.nixlore.dev> <583005.patch.1ebca8ecbbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583005#discussion_r4517317807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udp2raw/package.nix b/pkgs/by-name/ud/udp2raw/package.nix
> @@ -19,28 +19,37 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # Add install target to CMakeLists.txt
> -    # https://github.com/wangyu-/udp2raw/pull/469
> -    (fetchpatch {
> -      url = "https://github.com/wangyu-/udp2raw/commit/4559e6d47bb69fda0fbd3fb4b7d04ddb1cf5e2ae.patch";
> -      hash = "sha256-2csZdXmMW89tjXhN5QIK0rnMSXlFjLvwGnmieeKRX90=";
> -    })
> +  nativeBuildInputs = [
> +    gnumake

```suggestion
```
thats in the stdenv already
