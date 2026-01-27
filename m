From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claude-code: 2.1.17 -> 2.1.19
Date: Tue, 27 Jan 2026 01:11:37 +0000
Message-ID: <483708.rc2729855696@nixpkgs.nixlore.dev>
In-Reply-To: <483708.patch.8d784d4d6b12@nixpkgs.nixlore.dev>
References: <483708@nixpkgs.nixlore.dev> <483708.patch.8d784d4d6b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483708#discussion_r2729855696
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -45,6 +40,7 @@ buildNpmPackage (finalAttrs: {
>    postInstall = ''
>      wrapProgram $out/bin/claude \
>        --set DISABLE_AUTOUPDATER 1 \
> +      --set DISABLE_INSTALLATION_CHECKS 1

this breaks the build -- note the lack of a backslash
