From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprutils: 0.9.0 -> 0.10.0, add logger as maintainer
Date: Sat, 18 Oct 2025 11:01:05 +0000
Message-ID: <448674.rc2442164043@nixpkgs.nixlore.dev>
In-Reply-To: <448674.rc2437964025@nixpkgs.nixlore.dev>
References: <448674@nixpkgs.nixlore.dev> <448674.rc2437964025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448674#discussion_r2442164043
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprutils/package.nix b/pkgs/by-name/hy/hyprutils/package.nix
> @@ -43,5 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.bsd3;
>      platforms = lib.platforms.linux ++ lib.platforms.freebsd;
>      teams = [ lib.teams.hyprland ];
> +    maintainers = with lib.maintainers; [ logger ];

It seems @i-am-logger might be temporarily away from GitHub, we may want to consider proceeding with the merge to land this release (which includes important bug fix) in a timely manner
