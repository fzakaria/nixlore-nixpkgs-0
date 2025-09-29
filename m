From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscan: init at 0.2.0
Date: Mon, 29 Sep 2025 07:30:50 +0000
Message-ID: <447054.rc2386973895@nixpkgs.nixlore.dev>
In-Reply-To: <447054.patch.14ac46e4984e@nixpkgs.nixlore.dev>
References: <447054@nixpkgs.nixlore.dev> <447054.patch.14ac46e4984e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447054#discussion_r2386973895
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostscan/package.nix b/pkgs/by-name/gh/ghostscan/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "ghostscan";
> +  version = "0-unstable-2025-09-28";

Let's see if we can get some tags -> https://github.com/h2337/ghostscan/issues/1
