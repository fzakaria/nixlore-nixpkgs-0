From: "cassandracomar" <cassandracomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Mon, 26 Jan 2026 20:08:11 +0000
Message-ID: <482695.rc2729078212@nixpkgs.nixlore.dev>
In-Reply-To: <482695.rc2722960401@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.rc2722960401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r2729078212
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinnacle/package.nix b/pkgs/by-name/pi/pinnacle/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +    description = "A WIP Smithay-based Wayland compositor, inspired by AwesomeWM and configured in Lua or Rust";
> +    homepage = "https://pinnacle-comp.github.io/pinnacle/";
> +    license = lib.licenses.gpl3;
> +    mainProgram = "pinnacle";
> +    platforms = lib.platforms.linux;
> +  };
> +
> +  # we need a newer version of luaposix than what's in nixpkgs

I found an overrides file that will let me update just the one package inside lua-modules so I did it that way. not positive if this will break other packages that depend on `luaposix`, though.
