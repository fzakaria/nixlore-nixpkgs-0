From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins: update on 2026-01-16
Date: Fri, 16 Jan 2026 17:02:25 +0000
Message-ID: <480748.rc2699285533@nixpkgs.nixlore.dev>
In-Reply-To: <480748.rc2699265545@nixpkgs.nixlore.dev>
References: <480748@nixpkgs.nixlore.dev> <480748.rc2699265545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480748#discussion_r2699285533
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/piper/default.nix b/pkgs/by-name/ya/yazi/plugins/piper/default.nix
> @@ -5,13 +5,13 @@
>  }:
>  mkYaziPlugin {
>    pname = "piper.yazi";
> -  version = "25.9.15-unstable-2025-12-31";
> +  version = "25.9.15-unstable-2026-01-12";

If we wanted to refactor to follow tags versioning we could implement a check phase that fails when it detects the version higher than our yazi version in tree. That was the reason for this design when yazi plugins would get updated before a release was cut and we'd get runtime errors.
