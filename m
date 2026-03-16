From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Mon, 16 Mar 2026 17:06:55 +0000
Message-ID: <485812.rc2941739951@nixpkgs.nixlore.dev>
In-Reply-To: <485812.rc2941299408@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev> <485812.rc2941299408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#discussion_r2941739951
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -45,27 +48,32 @@ let
> [...]
> -    hash = "sha256-P2boCbGB66X8LB4sZHGFO8lqHbv6F4kqGVMGBd9yKu0=";
> +    hash = "sha256-MoPwKb2ViEzWmnnNQsqT7uUra6zjfRbhVpcxmFORCYg=";
> +  };
> +
> +  gtk-protocols = fetchurl {
> +    url = "https://raw.githubusercontent.com/GNOME/gtk/refs/heads/main/gdk/wayland/protocol/gtk-shell.xml";
> +    hash = "sha256-o92IsnRtYv9oOa1Bg5BuOG1PhqQ1p9iJXW658HhsX9M=";
>    };

Oh, my bad. I failed to notice that.
I'll work on using commit hash over the head.

This PR has been a bit of an annoyance to debug overall, it took me 3 days to get it working, mostly due to the regex bug on jcef and the ant wrapper issue I encountered before.
