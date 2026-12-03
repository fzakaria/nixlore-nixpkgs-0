From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonwave: init at 1.4.2
Date: Thu, 03 Dec 2026 23:47:38 +0000
Message-ID: <588659.rc4793214140@nixpkgs.nixlore.dev>
In-Reply-To: <588659.patch.4c202c6c9039@nixpkgs.nixlore.dev>
References: <588659@nixpkgs.nixlore.dev> <588659.patch.4c202c6c9039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588659#discussion_r4793214140
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonwave/package.nix b/pkgs/by-name/mo/moonwave/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  sourceRoot = "${finalAttrs.src.name}/cli";
> +
> +  npmDepsHash = "sha256-i8AWDjrSMIMaHRM7nDiQwf703M1i0BZepRE3Occ5i8g=";
> +  npmBuildScript = "tsc";
> +
> +  nativeBuildInputs = [
> +    makeWrapper

```suggestion
    makeBinaryWrapper
```
