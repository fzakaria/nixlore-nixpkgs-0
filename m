From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicode-paracode: 2.9 -> 3.2-unstable-2025-01-31
Date: Thu, 25 Dec 2025 08:44:11 +0000
Message-ID: <472734.rc2646743759@nixpkgs.nixlore.dev>
In-Reply-To: <472734.patch.6e16887fc3af@nixpkgs.nixlore.dev>
References: <472734@nixpkgs.nixlore.dev> <472734.patch.6e16887fc3af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472734#discussion_r2646743759
X-GitHub-Login: Aleksanaa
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

`2.9-unstable-2025-01-31`
