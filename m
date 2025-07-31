From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.57.0 -> 0.58.0
Date: Thu, 31 Jul 2025 15:01:48 +0000
Message-ID: <429280.rc2245654058@nixpkgs.nixlore.dev>
In-Reply-To: <429280.patch.88d645ceb544@nixpkgs.nixlore.dev>
References: <429280@nixpkgs.nixlore.dev> <429280.patch.88d645ceb544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429280#discussion_r2245654058
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
> @@ -65,11 +65,6 @@ buildGo124Module rec {
>      patchShebangs ui/bin/update-workbox.sh
>    '';
>  
> -  patches = [
> -    # Until https://github.com/navidrome/navidrome/pull/4302 is released
> -    ./0001-test-fix-Use-bin-sh-as-mock_mpv.sh-interpreter-4301.patch

Please also remove the patch file from the tree.
