From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rar: 7.01 -> 7.12; generate manpage from rar.txt
Date: Tue, 21 Oct 2025 13:11:41 +0000
Message-ID: <453045.rc2448203518@nixpkgs.nixlore.dev>
In-Reply-To: <453045.rc2448199662@nixpkgs.nixlore.dev>
References: <453045@nixpkgs.nixlore.dev> <453045.rc2448199662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453045#discussion_r2448203518
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rar/package.nix b/pkgs/by-name/ra/rar/package.nix
> @@ -4,35 +4,27 @@
> [...]
> +  version = "7.12";
>    downloadVersion = lib.replaceStrings [ "." ] [ "" ] version;
>    # Use `./update.sh` to generate the entries below
>    srcs = {
> -    i686-linux = {
> -      url = "https://www.rarlab.com/rar/rarlinux-x32-${downloadVersion}.tar.gz";
> -      hash = "sha256-1CSbxM7arGpn4Yj5fHEFKcDURFPrC2+XptLoaDH8LDs=";
> -    };

You can remove it, that is fine.
