From: "karaolidis" <karaolidis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Thu, 16 Jul 2026 08:34:42 +0000
Message-ID: <541612.rc3593861707@nixpkgs.nixlore.dev>
In-Reply-To: <541612.r4711896239@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev> <541612.r4711896239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#discussion_r3593861707
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisparr-eros/package.nix b/pkgs/by-name/wh/whisparr-eros/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +let
> +  inherit (lib.cli) toCommandLineGNU;
> +  inherit (lib.lists) init last optional;
> +  inherit (lib.meta) getExe';
> +  inherit (lib.strings) join optionalString;
> +  inherit (lib.versions) splitVersion;
> +  ffprobe = getExe' servarr-ffmpeg "ffprobe";
> +in

Nit but I think all of these are used only once, so there's no reason to have them in a let binding?
