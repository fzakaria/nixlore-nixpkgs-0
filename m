From: "thegu5" <thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shira: init at 1.7.1-unstable-2025-08-31
Date: Mon, 01 Sep 2025 03:24:39 +0000
Message-ID: <439052.rc2312813274@nixpkgs.nixlore.dev>
In-Reply-To: <439052.rc2312807857@nixpkgs.nixlore.dev>
References: <439052@nixpkgs.nixlore.dev> <439052.rc2312807857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439052#discussion_r2312813274
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shira/package.nix b/pkgs/by-name/sh/shira/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +python3.pkgs.buildPythonApplication {
> +  pname = "shira";
> +  version = "unstable-2025-08-31";

Thanks, fixed :)
