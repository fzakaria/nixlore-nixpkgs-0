From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shrinkray: init at 25.9.1-unstable-2025-09-11
Date: Tue, 28 Oct 2025 23:10:01 +0000
Message-ID: <455077.rc2471295779@nixpkgs.nixlore.dev>
In-Reply-To: <455077.rc2469374599@nixpkgs.nixlore.dev>
References: <455077@nixpkgs.nixlore.dev> <455077.rc2469374599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455077#discussion_r2471295779
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shrinkray/package.nix b/pkgs/by-name/sh/shrinkray/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  python3,
> +}:
> +
> +python3.pkgs.buildPythonApplication {
> +  pname = "shrinkray";
> +  version = "25.9.1-unstable-2025-09-11nkr";

Editor mistake, fixed.
