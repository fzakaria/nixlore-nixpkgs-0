From: "MartiniMoe" <MartiniMoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sointu: init at 0.4.1-unstable-2025-08-13
Date: Thu, 21 Aug 2025 12:02:57 +0000
Message-ID: <433507.rc2290835608@nixpkgs.nixlore.dev>
In-Reply-To: <433507.rc2290038298@nixpkgs.nixlore.dev>
References: <433507@nixpkgs.nixlore.dev> <433507.rc2290038298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433507#discussion_r2290835608
X-GitHub-Login: MartiniMoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sointu/package.nix b/pkgs/by-name/so/sointu/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  libGL,
> +  libxkbcommon,
> +  vulkan-headers,
> +  wayland,
> +  xorg,
> +}:
> +
> +buildGo123Module {

Thanks for pointing this out. I will avoid this for future contributions!
