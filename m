From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephgui-wry: init at 5.4.1
Date: Fri, 02 Jan 2026 05:20:47 +0000
Message-ID: <471304.rc2656847518@nixpkgs.nixlore.dev>
In-Reply-To: <471304.rc2656582226@nixpkgs.nixlore.dev>
References: <471304@nixpkgs.nixlore.dev> <471304.rc2656582226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471304#discussion_r2656847518
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gephgui-wry/package.nix b/pkgs/by-name/ge/gephgui-wry/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  stdenv,
> +  glib,
> +  copyDesktopItems,
> +  wrapGAppsHook4,
> +}:
> +let
> +  version = "5.4.0";
> +  src = fetchFromGitHub {

Primarily to ensure consistency with the official version numbering, I'm unsure whether using wry repo directly will allow the nixpkgs-update-bot to handle updates correctly.
