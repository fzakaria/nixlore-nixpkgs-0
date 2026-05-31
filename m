From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains-jdk: 25.0.2b329.72 -> 25.0.2b432.48
Date: Sun, 31 May 2026 07:18:35 +0000
Message-ID: <518078.rc3329854602@nixpkgs.nixlore.dev>
In-Reply-To: <518078.patch.16cc0e12732d@nixpkgs.nixlore.dev>
References: <518078@nixpkgs.nixlore.dev> <518078.patch.16cc0e12732d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518078#discussion_r3329854602
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -21,6 +21,8 @@ let
>        url = "https://raw.githubusercontent.com/GNOME/gtk/${rev}/gdk/wayland/protocol/gtk-shell.xml";
>        hash = hash;
>      };
> +  javaVersion = "25.0.2";
> +  build = "432.48";

I'd personally consider splitting the "reuse version+build" refactor and "329.72 -> 432.48" update into two distinct commits (in that order). It makes the history and line-blame easier to follow, reverts and cherry-picks easier, etc.
