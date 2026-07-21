From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libmonome, serialosc: init
Date: Tue, 21 Jul 2026 15:34:14 +0000
Message-ID: <511616.rc3623494314@nixpkgs.nixlore.dev>
In-Reply-To: <511616.patch.11c0a29e6206@nixpkgs.nixlore.dev>
References: <511616@nixpkgs.nixlore.dev> <511616.patch.11c0a29e6206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511616#discussion_r3623494314
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmonome/package.nix b/pkgs/by-name/li/libmonome/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "C library for interacting with monome devices (grids, arcs)";
> +    homepage = "https://github.com/monome/libmonome";
> +    license = lib.licenses.isc;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ ];

New packages must have a maintainer. Please add yourself to maintainer-list.nix
