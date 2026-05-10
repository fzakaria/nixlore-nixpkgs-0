From: "nic11" <nic11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove Mesa dependencies
Date: Sun, 10 May 2026 20:28:03 +0000
Message-ID: <518611.rc3215467352@nixpkgs.nixlore.dev>
In-Reply-To: <518611.patch.0c816328ae81@nixpkgs.nixlore.dev>
References: <518611@nixpkgs.nixlore.dev> <518611.patch.0c816328ae81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518611#discussion_r3215467352
X-GitHub-Login: nic11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -179,7 +178,6 @@ let
>        pkgs.libxi
>        pkgs.libxkbcommon
>        pkgs.libxslt
> -      pkgs.mesa
>        pkgs.mesa-demos

I'm just a random guy passing by, but `mesa-demos` probably should not be here either
