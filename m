From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwq: init at 0.1.1
Date: Wed, 17 Dec 2025 15:14:41 +0000
Message-ID: <465521.rc2627467323@nixpkgs.nixlore.dev>
In-Reply-To: <465521.rc2627420109@nixpkgs.nixlore.dev>
References: <465521@nixpkgs.nixlore.dev> <465521.rc2627420109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465521#discussion_r2627467323
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gw/gwq/package.nix b/pkgs/by-name/gw/gwq/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  fetchFromGitHub,
> +  git,
> +  installShellFiles,
> +  makeWrapper,
> +  tmux,
> +}:
> +
> +buildGoModule rec {

https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370 `finalAttrs` is more preferred nowadays
