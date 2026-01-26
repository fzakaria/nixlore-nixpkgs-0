From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Mon, 26 Jan 2026 20:40:00 +0000
Message-ID: <482695.rc2729172767@nixpkgs.nixlore.dev>
In-Reply-To: <482695.rc2722960401@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.rc2722960401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r2729172767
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

Weird, i do see our package should be updated.. for some reason it hasn't been getting updated https://luarocks.org/modules/gvvaughan/luaposix We're on `34.1.1-1` still and they have [36.3-1](https://luarocks.org/modules/gvvaughan/luaposix/36.3-1)
