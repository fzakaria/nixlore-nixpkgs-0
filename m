From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watt: init at 1.2.0
Date: Fri, 12 Jun 2026 12:28:27 +0000
Message-ID: <530895.rc3403324111@nixpkgs.nixlore.dev>
In-Reply-To: <530895.rc3403248588@nixpkgs.nixlore.dev>
References: <530895@nixpkgs.nixlore.dev> <530895.rc3403248588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530895#discussion_r3403324111
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watt/package.nix b/pkgs/by-name/wa/watt/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +    # Avoid populating PATH with an 'xtask' cmd
> +    rm $out/bin/xtask
> +
> +    install -Dm644 dbus/net.hadess.PowerProfiles.conf \
> +      $out/share/dbus-1/system.d/net.hadess.PowerProfiles.conf
> +  '';
> +

Additionally, update script for `@r-ryantm`
