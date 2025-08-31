From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vital: add desktop entry, set license to unfree
Date: Sun, 31 Aug 2025 21:51:39 +0000
Message-ID: <433015.rc2312644731@nixpkgs.nixlore.dev>
In-Reply-To: <433015.patch.e3ee153e74cc@nixpkgs.nixlore.dev>
References: <433015@nixpkgs.nixlore.dev> <433015.patch.e3ee153e74cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433015#discussion_r2312644731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vital/package.nix b/pkgs/by-name/vi/vital/package.nix
> @@ -65,19 +75,38 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      description = "Spectral warping wavetable synth";
>      homepage = "https://vital.audio/";
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> -    license = with licenses; [
> -      unfree
> -      gpl3Plus
> -    ];
> +    license = licenses.unfree;

Would be great to link the license here
