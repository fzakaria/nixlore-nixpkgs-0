From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] attyx: init at 0.2.47
Date: Sat, 28 Feb 2026 19:42:31 +0000
Message-ID: <495068.rc2867811025@nixpkgs.nixlore.dev>
In-Reply-To: <495068.patch.9feb2a0ed0eb@nixpkgs.nixlore.dev>
References: <495068@nixpkgs.nixlore.dev> <495068.patch.9feb2a0ed0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495068#discussion_r2867811025
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/attyx/package.nix b/pkgs/by-name/at/attyx/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  libx11,
> +  libxcursor,
> +  libxrandr,
> +  libxi,
> +}:
> +
> +let
> +  zig-toml = fetchgit {

Why not fetchFromGitHub?
