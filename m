From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hypr{launcher,pwcenter,toolkit,wire}: init at 0.1.0
Date: Wed, 22 Oct 2025 09:36:19 +0000
Message-ID: <453264.rc2451219366@nixpkgs.nixlore.dev>
In-Reply-To: <453264.rc2449724968@nixpkgs.nixlore.dev>
References: <453264@nixpkgs.nixlore.dev> <453264.rc2449724968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453264#discussion_r2451219366
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlauncher/package.nix b/pkgs/by-name/hy/hyprlauncher/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  meta = {
> +    inherit (finalAttrs.src.meta) homepage;
> +    description = "A multipurpose and versatile launcher / picker for Hyprland";
> +    license = lib.licenses.bsd3;
> +    teams = [ lib.teams.hyprland ];
> +    inherit (wayland.meta) platforms;
> +    broken = gcc15Stdenv.hostPlatform.isDarwin;

I've changed it to linux + freebsd. Please let me know, wether I should change this.
