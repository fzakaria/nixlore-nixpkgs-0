From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: 4.12.1 -> 4.14.0
Date: Thu, 17 Jul 2025 18:14:52 +0000
Message-ID: <426123.rc2213989023@nixpkgs.nixlore.dev>
In-Reply-To: <426123.patch.0bb0b203b874@nixpkgs.nixlore.dev>
References: <426123@nixpkgs.nixlore.dev> <426123.patch.0bb0b203b874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426123#discussion_r2213989023
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sleuthkit/package.nix b/pkgs/by-name/sl/sleuthkit/package.nix
> @@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      outputHashMode = "recursive";
>      outputHashAlgo = "sha256";
> -    outputHash = "sha256-mc/KQrwn3xpPI0ngOLcpoQDaJJm/rM8XgaX//5PiRZk=";
> +    outputHash = "sha256-mC/KQrwn3xpPI0ngOLcpoQDaJJm/rM8XgaX//5PiRZk=";

```suggestion
    outputHash = "sha256-HfO8yWlL16NuXQ+NWIHwii69Vfb1vvSmNC3+6p0ALdg=";
```
