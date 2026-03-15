From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.telethon, mautrix-telethon: fix build
Date: Sun, 15 Mar 2026 01:20:44 +0000
Message-ID: <499456.rc2936084463@nixpkgs.nixlore.dev>
In-Reply-To: <499456.rc2935423224@nixpkgs.nixlore.dev>
References: <499456@nixpkgs.nixlore.dev> <499456.rc2935423224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499456#discussion_r2936084463
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
> @@ -1,31 +1,46 @@
> [...]
>    withE2BE ? true,
>  }:
>  
>  let
> -  python = python3.override {
> -    self = python;
> -    packageOverrides = self: super: {
> -      tulir-telethon = self.telethon.overridePythonAttrs (oldAttrs: rec {

I asked about on this on Matrix and apparently either way is fine once a package is using `finalAttrs`.
