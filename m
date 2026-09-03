From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] sweet-kde: init at 0-unstable-2025-04-25
Date: Thu, 03 Sep 2026 01:02:13 +0000
Message-ID: <559318.rc3920083637@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318#discussion_r3920083637
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/sweet-kde/package.nix b/pkgs/by-name/sk/sweet-kde/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  gitUpdater,
> +  lib,
> +  stdenvNoCC,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "sweet-kde";
> +  version = "1.0.0";

I was unable to find anything regarding the version 1.0.0 release, so maybe you should use `version = "0-unstable-2025-04-25";` as per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
