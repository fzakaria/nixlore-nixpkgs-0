From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sun, 04 Oct 2026 18:02:02 +0000
Message-ID: <491344.rc4178715707@nixpkgs.nixlore.dev>
In-Reply-To: <491344.rc3670102403@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.rc3670102403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r4178715707
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +      --set VORTEX_PROTON_WRAPPER ${lib.getExe steam-run-free} \
> +      --inherit-argv0
> +
> +    makeWrapper "$out/bin/vortex" "$out/bin/vortex-nxm" \
> +      --add-flags --download
> +
> +    install -Dm644 assets/images/vortex.png \
> +      "$out/share/icons/hicolor/256x256/apps/vortex.png"

I added icoutils and [installed the available 32-bit PNG icons from `vortex.ico`](https://github.com/NixOS/nixpkgs/blob/4d03b97ebc62118f88d90c5f2442ea9d79a5eb94/pkgs/by-name/vo/vortex/package.nix#L314-L320). The hosted package build passed.

AI-assisted: OpenCode (Sol-6.1).
