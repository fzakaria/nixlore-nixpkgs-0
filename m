From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradia: add passthru.updateScript, 1.7.1 -> 1.9.0
Date: Fri, 08 Aug 2025 11:00:19 +0000
Message-ID: <430765.rc2262639499@nixpkgs.nixlore.dev>
In-Reply-To: <430765.patch.e63f7497a741@nixpkgs.nixlore.dev>
References: <430765@nixpkgs.nixlore.dev> <430765.patch.e63f7497a741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430765#discussion_r2262639499
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
> @@ -18,17 +18,18 @@
> [...]
>    libsoup_3,
>    bash,
> +  nix-update-script,
>  }:
>  python3Packages.buildPythonApplication rec {
>    pname = "gradia";
> -  version = "1.7.1";
> +  version = "1.8.0";

v1.9.0 is out
https://github.com/AlexanderVanhee/Gradia/releases/tag/v1.9.0
