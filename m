From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lichess-bot: add updateScript, 2025.12.23.1 -> 2026.1.11.1
Date: Thu, 08 Jan 2026 08:04:39 +0000
Message-ID: <477980.rc2671325993@nixpkgs.nixlore.dev>
In-Reply-To: <477980.patch.1c7e94b2450d@nixpkgs.nixlore.dev>
References: <477980@nixpkgs.nixlore.dev> <477980.patch.1c7e94b2450d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477980#discussion_r2671325993
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lichess-bot/package.nix b/pkgs/by-name/li/lichess-bot/package.nix
> @@ -2,18 +2,19 @@
> [...]
>    fetchFromGitHub,
> +  nix-update-script,
>  }:
>  
>  python3Packages.buildPythonApplication {
>    pname = "lichess-bot";
> -  version = "2025.12.23.1";
> +  version = "1.1.3-unstable-2026-01-07";

To consider https://github.com/NixOS/nixpkgs/pull/476085#issuecomment-3705838751 and enabling `versionCheckHook`, I'll try using upstream version format rather than `unstable`.
