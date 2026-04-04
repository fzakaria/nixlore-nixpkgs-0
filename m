From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_serial-studio:_3.1.10-unstable-2025-12-12_?= =?utf-8?q?=E2=86=92_3.2.4?=
Date: Sat, 04 Apr 2026 09:08:28 +0000
Message-ID: <500491.rc3035370986@nixpkgs.nixlore.dev>
In-Reply-To: <500491.rc2972233617@nixpkgs.nixlore.dev>
References: <500491@nixpkgs.nixlore.dev> <500491.rc2972233617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500491#discussion_r3035370986
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serial-studio/package.nix b/pkgs/by-name/se/serial-studio/package.nix
> @@ -4,29 +4,34 @@
> [...]
> +    hash = "sha256-KY7ePFeO29jKnaFbP5IJo1Z/OqldTvmZUGuzZ+yqyK8=";
>    };
>  
>    nativeBuildInputs = [
>      cmake
>      qt6.wrapQtAppsHook
>      pkg-config
> +    wrapGAppsHook3 # required for FileChooser

Fixed
