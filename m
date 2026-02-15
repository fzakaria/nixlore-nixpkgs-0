From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] space-station-14-launcher: 0.36.1 -> 0.37.1; add coca to maintainers
Date: Sun, 15 Feb 2026 18:19:28 +0000
Message-ID: <481724.rc2809785684@nixpkgs.nixlore.dev>
In-Reply-To: <481724.patch.b9e5ff666335@nixpkgs.nixlore.dev>
References: <481724@nixpkgs.nixlore.dev> <481724.patch.b9e5ff666335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481724#discussion_r2809785684
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
> @@ -36,19 +36,22 @@
>    # Path to set ROBUST_SOUNDFONT_OVERRIDE to, essentially the default soundfont used.
>    soundfont-path ? "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2",
>  }:
> -buildDotnetModule rec {
> +let

Why was `pname` and `version` lifted? This will cause the package to have incorrect version in metadata.
