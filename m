From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown-or-switch: init at 1.1.3
Date: Sun, 01 Mar 2026 12:16:04 +0000
Message-ID: <447227.rc2868928986@nixpkgs.nixlore.dev>
In-Reply-To: <447227.rc2868091802@nixpkgs.nixlore.dev>
References: <447227@nixpkgs.nixlore.dev> <447227.rc2868091802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447227#discussion_r2868928986
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shutdown_or_switch/package.nix b/pkgs/by-name/sh/shutdown_or_switch/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/plasma/plasmoids/
> +    cp -r $src/package $out/share/plasma/plasmoids/org.kde.plasma.shutdownorswitch

done
