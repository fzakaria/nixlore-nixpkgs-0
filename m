From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] better-adb-sync: init at 1.4.0
Date: Fri, 16 Jan 2026 00:12:41 +0000
Message-ID: <478934.rc2696412631@nixpkgs.nixlore.dev>
In-Reply-To: <478934.rc2696317554@nixpkgs.nixlore.dev>
References: <478934@nixpkgs.nixlore.dev> <478934.rc2696317554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478934#discussion_r2696412631
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-adb-sync/package.nix b/pkgs/by-name/be/better-adb-sync/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +  android-tools,
> +}:
> +
> +python3Packages.buildPythonApplication rec {

What is the benefit of using a function here instead of a rec attrset?
