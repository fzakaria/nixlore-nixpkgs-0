From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Fri, 30 Jan 2026 10:03:53 +0000
Message-ID: <483099.rc2745519211@nixpkgs.nixlore.dev>
In-Reply-To: <483099.rc2745382215@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev> <483099.rc2745382215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#discussion_r2745519211
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -1,30 +1,328 @@
> [...]
> -    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
>      license = lib.licenses.agpl3Only;
> -    platforms = [
> -      "x86_64-linux"
> -      "x86_64-darwin"
> -      "aarch64-darwin"
> -    ];
> +    platforms = firefox-esr-140-unwrapped.meta.platforms;

```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin;```
