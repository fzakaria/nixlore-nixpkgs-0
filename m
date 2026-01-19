From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwq: init at 0.0.11
Date: Mon, 19 Jan 2026 12:48:23 +0000
Message-ID: <481315.rc2704645162@nixpkgs.nixlore.dev>
In-Reply-To: <481315.patch.ac802be86ad5@nixpkgs.nixlore.dev>
References: <481315@nixpkgs.nixlore.dev> <481315.patch.ac802be86ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481315#discussion_r2704645162
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gw/gwq/package.nix b/pkgs/by-name/gw/gwq/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "gwq";
> +  version = "0.0.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "d-kuro";
> +    repo = "gwq";

This PR appears dup of https://github.com/NixOS/nixpkgs/pull/465521
