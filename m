From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Imapsync: 2.290 -> 2.314
Date: Mon, 22 Dec 2025 06:22:36 +0000
Message-ID: <471264.rc2638807773@nixpkgs.nixlore.dev>
In-Reply-To: <471264.patch.017b7574fcc0@nixpkgs.nixlore.dev>
References: <471264@nixpkgs.nixlore.dev> <471264.patch.017b7574fcc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471264#discussion_r2638807773
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imapsync/package.nix b/pkgs/by-name/im/imapsync/package.nix
> @@ -9,11 +9,11 @@
> [...]
>    pname = "imapsync";
> -  version = "2.290";
> +  version = "2.314";
>  
>    src = fetchurl {
> -    url = "https://imapsync.lamiral.info/dist/old_releases/${finalAttrs.version}/imapsync-${finalAttrs.version}.tgz";
> -    hash = "sha256-uFhTxnaUDP793isfpF/7T8d4AnXDL4uN6zU8igY+EFE=";
> +    url = "https://imapsync.lamiral.info/dist2/imapsync-${finalAttrs.version}.tgz";

```suggestion
    url = "https://imapsync.lamiral.info/dist/old_releases/imapsync-${finalAttrs.version}.tgz";
```
