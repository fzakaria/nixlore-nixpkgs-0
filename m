From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-wakatime-ls: init at 0.1.10
Date: Fri, 12 Jun 2026 08:03:11 +0000
Message-ID: <512098.rc3401691140@nixpkgs.nixlore.dev>
In-Reply-To: <512098.patch.c0993dedbbd3@nixpkgs.nixlore.dev>
References: <512098@nixpkgs.nixlore.dev> <512098.patch.c0993dedbbd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512098#discussion_r3401691140
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-wakatime-ls/package.nix b/pkgs/by-name/ze/zed-wakatime-ls/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  fetchFromGitHub,
> +  versionCheckHook,
> +}:
> +
> +# Usage:
> +# Add "zed-wakatime-ls" to programs.zed-editor.extraPackages in home-manager
> +# or just globally in home.packages or environment.systemPackages
> +# to allow the WakaTime extension to find and run the language server

I don't think it should be in a comment in the derivation. Virtually no one will read it. I would write documentation:
- either in wiki.nixos.org maybe in the zed page
- or I've seen people put such instructions in meta.long description. This would appear in search.nixos.org
