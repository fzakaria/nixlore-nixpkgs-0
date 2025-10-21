From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rar: 7.01 -> 7.12; generate manpage from rar.txt
Date: Tue, 21 Oct 2025 13:10:48 +0000
Message-ID: <453045.rc2448199662@nixpkgs.nixlore.dev>
In-Reply-To: <453045.patch.ba269f70bcbe@nixpkgs.nixlore.dev>
References: <453045@nixpkgs.nixlore.dev> <453045.patch.ba269f70bcbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453045#discussion_r2448199662
X-GitHub-Login: mksafavi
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

The 32bit version return 404. I don't know if it's still available. 
It's not listed here: https://www.rarlab.com/download.htm
