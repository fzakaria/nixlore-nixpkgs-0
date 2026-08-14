From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] {net, disk, sys}watch: add tomasrivera as maintainer, update homepage and changelog, remove versionCheckProgramArg, add optional dependency
Date: Fri, 14 Aug 2026 20:17:12 +0000
Message-ID: <551775.rc3786898081@nixpkgs.nixlore.dev>
In-Reply-To: <551775.rc3786524409@nixpkgs.nixlore.dev>
References: <551775@nixpkgs.nixlore.dev> <551775.rc3786524409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551775#discussion_r3786898081
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diskwatch/package.nix b/pkgs/by-name/di/diskwatch/package.nix
> @@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    meta = {
>      description = "Single-host, read-only disk diagnostics TUI";
> -    homepage = "https://github.com/matthart1983/diskwatch";
> +    homepage = "https://netwatchlabs.com/labs/diskwatch";

Resolved. I had removed the www after testing the links to shorten them a bit, but it broke them apparently
