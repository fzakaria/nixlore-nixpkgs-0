From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceshelf: update 0-unstable-2019-07-03 -> 0-unstable-2025-06-30
Date: Sat, 08 Nov 2025 17:23:04 +0000
Message-ID: <459723.rc2507029118@nixpkgs.nixlore.dev>
In-Reply-To: <459723.patch.47c92bebcdd1@nixpkgs.nixlore.dev>
References: <459723@nixpkgs.nixlore.dev> <459723.patch.47c92bebcdd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459723#discussion_r2507029118
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/iceshelf/package.nix b/pkgs/by-name/ic/iceshelf/package.nix
> @@ -3,31 +3,34 @@
> [...]
> +  par2cmdline,
>    python3,
>  }:
>  
>  python3.pkgs.buildPythonApplication {
>    pname = "iceshelf";
> -  version = "0-unstable-2019-07-03";
> +  version = "0-unstable-2025-06-30";

the titles (both commit and PR must include the full `version` values)
