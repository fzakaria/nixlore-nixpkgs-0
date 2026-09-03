From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Thu, 03 Sep 2026 15:36:45 +0000
Message-ID: <553326.rc3926109512@nixpkgs.nixlore.dev>
In-Reply-To: <553326.rc3925936827@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.rc3925936827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3926109512
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix b/pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix
> @@ -0,0 +1,96 @@
> [...]
> +  ];
> +
> +  patches = [
> +    ./requires-glib.patch
> +  ];
> +
> +  postPatch = ''
> +    for f in {configure,ltmain.sh,m4/libtool.m4}; do

I don't really want to make any non-necessary changes from the original even if it doesn't really make a difference.
