From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixbit: init at 0.1.5, nixos/nixbit: init module
Date: Thu, 23 Oct 2025 16:32:00 +0000
Message-ID: <454801.rc2455933195@nixpkgs.nixlore.dev>
In-Reply-To: <454801.rc2454583075@nixpkgs.nixlore.dev>
References: <454801@nixpkgs.nixlore.dev> <454801.rc2454583075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454801#discussion_r2455933195
X-GitHub-Login: yuannan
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

I think it makes it easier to maintain software in the long as you can you quickly see what is needed at glance, if anyone wants to extend it, it's also easier to see what you can slot in instead of just putting everything at the bottom.

If you disagree that's okay, it's not critical, but it is something I like to do with my own code.
