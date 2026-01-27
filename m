From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshutdown: init at 0-unstable-2026-01-11
Date: Tue, 27 Jan 2026 17:46:30 +0000
Message-ID: <471442.rc2733161924@nixpkgs.nixlore.dev>
In-Reply-To: <471442.patch.daf2f4b9b885@nixpkgs.nixlore.dev>
References: <471442@nixpkgs.nixlore.dev> <471442.patch.daf2f4b9b885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471442#discussion_r2733161924
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprshutdown/package.nix b/pkgs/by-name/hy/hyprshutdown/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  glaze,
> +  aquamarine,
> +  hyprgraphics,
> +  cairo,
> +  nix-update-script,
> +}:
> +
> +gcc15Stdenv.mkDerivation (finalAttrs: {

Is there a specific reason for pinning this?
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
