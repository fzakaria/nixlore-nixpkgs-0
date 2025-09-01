From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perf: clean up, fix compliance issue
Date: Mon, 01 Sep 2025 15:38:48 +0000
Message-ID: <439229.rc2314249320@nixpkgs.nixlore.dev>
In-Reply-To: <439229.rc2314224992@nixpkgs.nixlore.dev>
References: <439229@nixpkgs.nixlore.dev> <439229.rc2314224992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439229#discussion_r2314249320
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perf/package.nix b/pkgs/by-name/pe/perf/package.nix
> @@ -206,6 +174,5 @@ stdenv.mkDerivation {
>      mainProgram = "perf";
>      maintainers = with maintainers; [ tobim ];
>      platforms = platforms.linux;

Do we have a consistent position in Nixpkgs on whether meta.license is the license of the output or of the sources?
