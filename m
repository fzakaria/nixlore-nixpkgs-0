From: "rrrnld" <rrrnld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libmonome, serialosc: init
Date: Tue, 13 Oct 2026 06:57:23 +0000
Message-ID: <511616.rc4255621480@nixpkgs.nixlore.dev>
In-Reply-To: <511616.rc3623494314@nixpkgs.nixlore.dev>
References: <511616@nixpkgs.nixlore.dev> <511616.rc3623494314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511616#discussion_r4255621480
X-GitHub-Login: rrrnld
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

@JeffreyBenjaminBrown is there a reason you're not listing yourself as a maintainer? I'd be happy to list myself instead if that helps.

I'm currently running the code in this PR to interface with my Monome Grid on my laptop running NixOS and was happy to find these packages, thanks!
