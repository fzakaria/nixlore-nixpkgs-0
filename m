From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltspice: 26.0.2 -> 26.1.1
Date: Mon, 28 Sep 2026 13:29:50 +0000
Message-ID: <567842.rc4122706280@nixpkgs.nixlore.dev>
In-Reply-To: <567842.patch.51539257bde7@nixpkgs.nixlore.dev>
References: <567842@nixpkgs.nixlore.dev> <567842.patch.51539257bde7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567842#discussion_r4122706280
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltspice/package.nix b/pkgs/by-name/lt/ltspice/package.nix
> @@ -11,7 +11,7 @@
>  }:
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "ltspice";
> -  version = "26.0.2";
> +  version = "26.1.1";
>    src = fetchurl {
>      url = "https://ltspice.analog.com/download/${finalAttrs.version}/LTspice64.msi";
>      hash = "sha256-SF2r0tfYKT3nM6OZcZ9lOO/aSlS0ixgaFOBycRhphNM=";

```suggestion
    hash = "sha256-JJ6948hOAfTOW1/3jGx1iPBJusha4WNfloz9vk9OzQM=";
```
