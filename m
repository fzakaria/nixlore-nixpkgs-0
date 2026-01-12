From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abra: init at 0.11.0-beta
Date: Mon, 12 Jan 2026 20:45:35 +0000
Message-ID: <441439.rc2683854586@nixpkgs.nixlore.dev>
In-Reply-To: <441439.rc2658710233@nixpkgs.nixlore.dev>
References: <441439@nixpkgs.nixlore.dev> <441439.rc2658710233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441439#discussion_r2683854586
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abra/package.nix b/pkgs/by-name/ab/abra/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  writeScript,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "abra";
> +  version = "0.11.0-beta";
> +
> +  src = fetchgit {

Updated, but there appear to be issues with upstreams Gitea instance so I could not test the changes.
