From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixbit: init at 0.1.5, nixos/nixbit: init module
Date: Thu, 23 Oct 2025 11:44:10 +0000
Message-ID: <454801.rc2454842628@nixpkgs.nixlore.dev>
In-Reply-To: <454801.rc2454583075@nixpkgs.nixlore.dev>
References: <454801@nixpkgs.nixlore.dev> <454801.rc2454583075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454801#discussion_r2454842628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixbit/package.nix b/pkgs/by-name/ni/nixbit/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ninja,
> +  pkg-config,
> +  kdePackages,
> +  qt6,
> +  libgit2,
> +  installShellFiles,
> +  xvfb-run,
> +  fetchFromGitHub,

It's really not that important if those are ordered or not.
