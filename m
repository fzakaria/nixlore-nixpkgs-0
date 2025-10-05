From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: revert removal and update to latest version
Date: Sun, 05 Oct 2025 16:06:44 +0000
Message-ID: <444821.rc2404550356@nixpkgs.nixlore.dev>
In-Reply-To: <444821.rc2404524517@nixpkgs.nixlore.dev>
References: <444821@nixpkgs.nixlore.dev> <444821.rc2404524517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444821#discussion_r2404550356
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
> @@ -0,0 +1,339 @@
> [...]
> +  });
> +in
> +if stdenvNoCC.hostPlatform.isLinux then
> +  linuxDrv
> +else if stdenvNoCC.hostPlatform.isDarwin then
> +  darwinDrv
> +else
> +  throw "No supported build."

Applied.
