From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-cli: 0.0.34 -> 0.0.36
Date: Sat, 21 Mar 2026 13:32:51 +0000
Message-ID: <501828.rc2969593129@nixpkgs.nixlore.dev>
In-Reply-To: <501828.patch.5a5e5aa877b2@nixpkgs.nixlore.dev>
References: <501828@nixpkgs.nixlore.dev> <501828.patch.5a5e5aa877b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501828#discussion_r2969593129
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-cli/package.nix b/pkgs/by-name/fi/filen-cli/package.nix
> @@ -1,83 +1,140 @@
> [...]
> +    '';
> +
> +    dontFixup = true;
>  
> -  inherit nodejs;
> +    outputHash =
> +      {
> +        aarch64-darwin = "sha256-+nTCiCEXsEz7YqRZkHlP3CWL7e7OPdds33BTwfqTL5c=";

I built it on aarch64-linux and x86_64-darwin:

```suggestion
        aarch64-darwin = "sha256-+nTCiCEXsEz7YqRZkHlP3CWL7e7OPdds33BTwfqTL5c=";
        aarch64-linux = "sha256-uvL498mHFXwoZpeCwsup4Iyh4l5buVnqLRBMyGVRIlA=";
        x86_64-darwin = "sha256-5nEB6JQLmHasxcIReoiLLLRdSiaT1CRAmGFVyqdd+VY=";
```
