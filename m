From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated version for GNOME 50 compatibility
Date: Sat, 18 Jul 2026 16:54:10 +0000
Message-ID: <543255.rc3608781890@nixpkgs.nixlore.dev>
In-Reply-To: <543255.patch.f2c2e97176a3@nixpkgs.nixlore.dev>
References: <543255@nixpkgs.nixlore.dev> <543255.patch.f2c2e97176a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543255#discussion_r3608781890
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pop-shell/default.nix b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
> @@ -10,13 +10,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "gnome-shell-extension-pop-shell";
> -  version = "1.2.0-unstable-2025-10-01";
> +  version = "master-branch-2026-07";

Wrong version string

```suggestion
  version = "1.2.0-unstable-2026-03-31";
```
