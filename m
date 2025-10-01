From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deco: fix build
Date: Wed, 01 Oct 2025 07:59:38 +0000
Message-ID: <426954.rc2393763921@nixpkgs.nixlore.dev>
In-Reply-To: <426954.patch.14b42392542f@nixpkgs.nixlore.dev>
References: <426954@nixpkgs.nixlore.dev> <426954.patch.14b42392542f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426954#discussion_r2393763921
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deco/package.nix b/pkgs/by-name/de/deco/package.nix
> @@ -25,17 +26,18 @@ stdenv.mkDerivation {
> [...]
> +    substituteInPlace $out/bin/deco --replace-fail "feh" "${feh}/bin/feh"
> +    substituteInPlace $out/bin/deco --replace-fail "xdpyinfo" "${xorg.xdpyinfo}/bin/xdpyinfo"
> +    substituteInPlace $out/bin/deco --replace-fail "xdg-user-dir" "${xdg-user-dirs}/bin/xdg-user-dir"
>    '';
>  
> -  meta = with lib; {
> +  meta = {
>      homepage = "https://github.com/ebzzry/deco";

```suggestion
    homepage = "https://github.com/vedatechnologiesinc/deco";
```
