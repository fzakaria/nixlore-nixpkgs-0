From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-cli: 0.0.34 -> 0.0.36
Date: Thu, 26 Mar 2026 21:43:45 +0000
Message-ID: <501828.rc2997824793@nixpkgs.nixlore.dev>
In-Reply-To: <501828.patch.5a5e5aa877b2@nixpkgs.nixlore.dev>
References: <501828@nixpkgs.nixlore.dev> <501828.patch.5a5e5aa877b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501828#discussion_r2997824793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-cli/package.nix b/pkgs/by-name/fi/filen-cli/package.nix
> @@ -1,83 +1,150 @@
> [...]
> +        aarch64-linux = "sha256-uvL498mHFXwoZpeCwsup4Iyh4l5buVnqLRBMyGVRIlA=";
> +        x86_64-darwin = "sha256-5nEB6JQLmHasxcIReoiLLLRdSiaT1CRAmGFVyqdd+VY=";
> +        x86_64-linux = "sha256-Ky+ewpdd5nKvRzXwEAUgT7P/OW3v6fdb2r6SGxZ/JEc=";
> +      }
> +      .${stdenv.hostPlatform.system}
> +        or (throw "${pname}: Platform ${stdenv.hostPlatform.system} is not packaged yet.");
> +
> +    outputHashAlgo = "sha256";

```suggestion
```
That is implied by the sri hash
