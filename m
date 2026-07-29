From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeefPlugins.playlist-manager: fix version, use hash
Date: Wed, 29 Jul 2026 13:31:44 +0000
Message-ID: <546916.rc3674721787@nixpkgs.nixlore.dev>
In-Reply-To: <546916.rc3673219212@nixpkgs.nixlore.dev>
References: <546916@nixpkgs.nixlore.dev> <546916.rc3673219212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546916#discussion_r3674721787
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/plugins/playlist-manager.nix b/pkgs/applications/audio/deadbeef/plugins/playlist-manager.nix
> @@ -9,13 +9,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "deadbeef-playlist-manager-plugin";
> -  version = "unstable-2021-05-02";
> +  version = "0-unstable-2021-05-02";

Oversight on my part- thanks.
