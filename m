From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprutils: 0.9.0 -> 0.10.0, add logger as maintainer
Date: Fri, 17 Oct 2025 01:28:45 +0000
Message-ID: <448674.rc2437977152@nixpkgs.nixlore.dev>
In-Reply-To: <448674.rc2437964025@nixpkgs.nixlore.dev>
References: <448674@nixpkgs.nixlore.dev> <448674.rc2437964025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448674#discussion_r2437977152
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprutils/package.nix b/pkgs/by-name/hy/hyprutils/package.nix
> @@ -43,5 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.bsd3;
>      platforms = lib.platforms.linux ++ lib.platforms.freebsd;
>      teams = [ lib.teams.hyprland ];
> +    maintainers = with lib.maintainers; [ logger ];

This is a minor change so I wouldn't block on that.
