From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Mon, 16 Mar 2026 17:09:39 +0000
Message-ID: <485812.rc2941754427@nixpkgs.nixlore.dev>
In-Reply-To: <485812.rc2941299408@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev> <485812.rc2941299408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#discussion_r2941754427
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

I'm not used to wayland, so if there are improvements that can be made around the changes related to it any help would be appreciated.

This was added as compile was failing due to missing protocol definitions.
