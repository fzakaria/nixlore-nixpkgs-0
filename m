From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: fix icons on Linux
Date: Mon, 05 Jan 2026 06:52:12 +0000
Message-ID: <477050.rc2660461228@nixpkgs.nixlore.dev>
In-Reply-To: <477050.patch.ac46ef950c3b@nixpkgs.nixlore.dev>
References: <477050@nixpkgs.nixlore.dev> <477050.patch.ac46ef950c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477050#discussion_r2660461228
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/linux.nix b/pkgs/by-name/lm/lmstudio/linux.nix
> @@ -9,6 +9,7 @@
>    stdenv,
>    lib,
>    passthru,
> +  pkgs,

Please pass graphicsmagick instead of all of pkgs
