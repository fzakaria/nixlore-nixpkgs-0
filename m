From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettier: don't put anything in package root, and wrap plugins properly
Date: Fri, 24 Oct 2025 02:05:08 +0000
Message-ID: <454726.rc2458392450@nixpkgs.nixlore.dev>
In-Reply-To: <454726.rc2457447245@nixpkgs.nixlore.dev>
References: <454726@nixpkgs.nixlore.dev> <454726.rc2457447245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454726#discussion_r2458392450
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
> @@ -103,7 +103,7 @@ let
>    nodeEntryPointOf =
>      plugin:
>      let
> -      pluginDir = "${plugin.outPath}/lib/node_modules/${plugin.packageName}";
> +      pluginDir = "${plugin.outPath}/lib/node_modules/${plugin.pname}";

Done!
