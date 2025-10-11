From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-rich-presence-plex: init at version 2.16.0
Date: Sat, 11 Oct 2025 09:22:26 +0000
Message-ID: <444191.rc2422669705@nixpkgs.nixlore.dev>
In-Reply-To: <444191.rc2370579879@nixpkgs.nixlore.dev>
References: <444191@nixpkgs.nixlore.dev> <444191.rc2370579879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444191#discussion_r2422669705
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discord-rich-presence-plex/package.nix b/pkgs/by-name/di/discord-rich-presence-plex/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    mkdir -p $out/bin
> +    makeWrapper \
> +    ${python3}/bin/python \
> +    $out/bin/discord-rich-presence-plex \
> +    --add-flags "$out/lib/discord-rich-presence-plex/main.py" \
> +    --prefix PYTHONPATH : "$out/lib/discord-rich-presence-plex:$PYTHONPATH" \
> +    --set DRPP_NO_PIP_INSTALL "true"
> +    runHook postInstall

Still relevant.
