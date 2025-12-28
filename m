From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicode-paracode: 2.9 -> 3.2-unstable-2025-01-31
Date: Sun, 28 Dec 2025 16:52:01 +0000
Message-ID: <472734.rc2649810065@nixpkgs.nixlore.dev>
In-Reply-To: <472734.rc2646743759@nixpkgs.nixlore.dev>
References: <472734@nixpkgs.nixlore.dev> <472734.rc2646743759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472734#discussion_r2649810065
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unicode-paracode/package.nix b/pkgs/by-name/un/unicode-paracode/package.nix
> @@ -8,46 +8,51 @@
> [...]
>  }:
>  
> -python3Packages.buildPythonApplication rec {
> -  pname = "unicode";
> -  version = "2.9";
> +python3Packages.buildPythonApplication {
> +  pname = "unicode-paracode";
> +  version = "0-unstable-2025-01-31";

Used `3.2-unstable-2025-01-31`, since the `unicode` script reports itself as 3.2.
