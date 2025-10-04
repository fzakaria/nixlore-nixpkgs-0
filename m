From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove aidalgol
Date: Sat, 04 Oct 2025 05:00:28 +0000
Message-ID: <448386.rc2403761675@nixpkgs.nixlore.dev>
In-Reply-To: <448386.patch.072a35019f44@nixpkgs.nixlore.dev>
References: <448386@nixpkgs.nixlore.dev> <448386.patch.072a35019f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448386#discussion_r2403761675
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogdl/package.nix b/pkgs/by-name/go/gogdl/package.nix
> @@ -32,7 +32,6 @@ python3Packages.buildPythonApplication rec {
>      mainProgram = "gogdl";
>      homepage = "https://github.com/Heroic-Games-Launcher/heroic-gogdl";
>      license = with licenses; [ gpl3 ];
> -    maintainers = with maintainers; [ aidalgol ];

You can add me as maintainer for `gogdl` too.
