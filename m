From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysconfig: init at 1.28.0.4712
Date: Fri, 24 Jul 2026 23:06:28 +0000
Message-ID: <544280.rc3648641237@nixpkgs.nixlore.dev>
In-Reply-To: <544280.patch.28286d801bf1@nixpkgs.nixlore.dev>
References: <544280@nixpkgs.nixlore.dev> <544280.patch.28286d801bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544280#discussion_r3648641237
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysconfig/package.nix b/pkgs/by-name/sy/sysconfig/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +
> +      mkdir -p $out/bin
> +      makeWrapper "$out/opt/sysconfig/sysconfig_gui.sh" $out/bin/sysconfig
> +      makeWrapper "$out/opt/sysconfig/sysconfig_cli.sh" $out/bin/sysconfig-cli
> +
> +      # Desktop entry
> +      mkdir -p $out/share/applications
> +      cp ${desktopItem}/share/applications/* $out/share/applications/

I think there is something like `installDesktopItems`
