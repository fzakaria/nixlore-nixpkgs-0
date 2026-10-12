From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rayburst: init at 4.0.1, drop motrix-next
Date: Mon, 12 Oct 2026 21:44:59 +0000
Message-ID: <566586.rc4252598674@nixpkgs.nixlore.dev>
In-Reply-To: <566586.patch.46e1c2783508@nixpkgs.nixlore.dev>
References: <566586@nixpkgs.nixlore.dev> <566586.patch.46e1c2783508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566586#discussion_r4252598674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rayburst/package.nix b/pkgs/by-name/ra/rayburst/package.nix
> @@ -103,29 +107,29 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
>    meta = {
> -    description = "Full-featured download manager, rebuilt from scratch with Tauri 2, Vue 3, and Rust";
> -    homepage = "https://github.com/AnInsomniacy/motrix-next";
> -    changelog = "https://github.com/AnInsomniacy/motrix-next/releases/tag/v${finalAttrs.version}";
> +    description = "Desktop download manager for files, torrents and streams";
> +    homepage = "https://github.com/AnInsomniacy/rayburst";
> +    changelog = "https://github.com/AnInsomniacy/rayburst/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/AnInsomniacy/rayburst/releases/tag/${finalAttrs.src.tag}";
```
