From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beansprout: init at 1.1.1
Date: Thu, 22 Oct 2026 06:32:47 +0000
Message-ID: <574533.rc4345234461@nixpkgs.nixlore.dev>
In-Reply-To: <574533.patch.f833c593fbfd@nixpkgs.nixlore.dev>
References: <574533@nixpkgs.nixlore.dev> <574533.patch.f833c593fbfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574533#discussion_r4345234461
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beansprout/package.nix b/pkgs/by-name/be/beansprout/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    mainProgram = "beansprout";
> +    inherit (zig.meta) platforms;
> +
> +    description = "DWM-style tiling window manager with built-in wallpaper and a clock/bar, written in Zig with configuration in Kdl";

can we make kdl all caps
