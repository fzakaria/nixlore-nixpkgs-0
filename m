From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-mixer: init at 3.2.0
Date: Sat, 04 Apr 2026 19:52:45 +0000
Message-ID: <506231.rc3035978004@nixpkgs.nixlore.dev>
In-Reply-To: <506231.rc3035958334@nixpkgs.nixlore.dev>
References: <506231@nixpkgs.nixlore.dev> <506231.rc3035958334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506231#discussion_r3035978004
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-mixer/package.nix b/pkgs/by-name/sd/sdl3-mixer/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +  outputs = [
> +    "lib"
> +    "dev"
> +    "out"
> +  ];
> +
> +  src = fetchurl {

if not, please document why
