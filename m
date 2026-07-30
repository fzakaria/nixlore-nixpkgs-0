From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder-tools: init at 0-unstable-2026-06-09
Date: Thu, 30 Jul 2026 13:39:22 +0000
Message-ID: <544735.rc3683141612@nixpkgs.nixlore.dev>
In-Reply-To: <544735.patch.17d9b5607a18@nixpkgs.nixlore.dev>
References: <544735@nixpkgs.nixlore.dev> <544735.patch.17d9b5607a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544735#discussion_r3683141612
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak-builder-tools/package.nix b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pathsToLink = [ "/bin" ];
> +
> +  derivationArgs = {
> +    inherit src;
> +    strictDeps = true;
> +  };
> +
> +  passthru.updateScript = unstableGitUpdater { };

:+1:
