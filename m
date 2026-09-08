From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chameleos: 0.2.0 -> 0.2.1
Date: Tue, 08 Sep 2026 02:48:48 +0000
Message-ID: <560734.rc3953892864@nixpkgs.nixlore.dev>
In-Reply-To: <560734.patch.21d3516aee8e@nixpkgs.nixlore.dev>
References: <560734@nixpkgs.nixlore.dev> <560734.patch.21d3516aee8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560734#discussion_r3953892864
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chameleos/package.nix b/pkgs/by-name/ch/chameleos/package.nix
> @@ -52,7 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    meta = {
>      description = "Screen annotation tool for niri and Hyprland";
>      homepage = "https://github.com/Treeniks/chameleos";
> -    license = lib.licenses.mit;
> +    license = lib.licenses.gpl3Plus;

Note: as in https://github.com/Treeniks/chameleos/blob/v0.2.1/Cargo.toml#L8.
