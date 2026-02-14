From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qcad: 3.32.5.0 -> 3.32.6.0
Date: Sat, 14 Feb 2026 16:13:58 +0000
Message-ID: <489318.rc2807644676@nixpkgs.nixlore.dev>
In-Reply-To: <489318.patch.03b1e9e83df4@nixpkgs.nixlore.dev>
References: <489318@nixpkgs.nixlore.dev> <489318.patch.03b1e9e83df4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489318#discussion_r2807644676
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10744,7 +10744,9 @@ with pkgs;
>  
>    qbittorrent-enhanced-nox = qbittorrent-enhanced.override { guiSupport = false; };
>  
> -  qcad = libsForQt5.callPackage ../applications/misc/qcad { };
> +  qcad = callPackage ../by-name/qc/qcad/package.nix {

You don't need it any more.
