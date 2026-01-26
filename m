From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Mon, 26 Jan 2026 21:38:45 +0000
Message-ID: <482695.rc2729357080@nixpkgs.nixlore.dev>
In-Reply-To: <482695.rc2722960401@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.rc2722960401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r2729357080
X-GitHub-Login: khaneliman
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

> the version is pinned in the maintainers/scripts/luarocks-packages.csv file because updating was breaking the build at the time. If cassandra can update luaposix without breaking dependent software, we can remove that pinning.

Ah, yes. I haven't looked at what is pinned in a long time.
