From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiosource: init at 1.4
Date: Fri, 30 Jan 2026 22:47:30 +0000
Message-ID: <473776.rc2748280023@nixpkgs.nixlore.dev>
In-Reply-To: <473776.rc2748275532@nixpkgs.nixlore.dev>
References: <473776@nixpkgs.nixlore.dev> <473776.rc2748275532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473776#discussion_r2748280023
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiosource/package.nix b/pkgs/by-name/au/audiosource/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/audiosource
> +    cp ${finalAttrs.passthru.apk} $out/share/audiosource/audiosource.apk
> +    cp audiosource $out/bin/audiosource
> +    chmod +x $out/bin/audiosource

https://nixos.org/manual/nixpkgs/unstable/#installshellfiles-installbin
