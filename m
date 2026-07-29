From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeefPlugins.playlist-manager: fix version, use hash
Date: Wed, 29 Jul 2026 10:19:20 +0000
Message-ID: <546916.rc3673219212@nixpkgs.nixlore.dev>
In-Reply-To: <546916.patch.c671f61b8bd3@nixpkgs.nixlore.dev>
References: <546916@nixpkgs.nixlore.dev> <546916.patch.c671f61b8bd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546916#discussion_r3673219212
X-GitHub-Login: Sigmanificient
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

What about https://github.com/kpcee/deadbeef-playlist-manager/blob/b1393022b2d9ea0a19b845420146e0fc56cd9c0a/main.c#L405 ?
