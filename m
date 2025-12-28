From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] censor: init at 0.3.0
Date: Sun, 28 Dec 2025 21:13:58 +0000
Message-ID: <472335.rc2649934102@nixpkgs.nixlore.dev>
In-Reply-To: <472335.rc2636358704@nixpkgs.nixlore.dev>
References: <472335@nixpkgs.nixlore.dev> <472335.rc2636358704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472335#discussion_r2649934102
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/censor/package.nix b/pkgs/by-name/ce/censor/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  version = "0.3.0";
> +  pyproject = false;
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "censor";
> +    repo = "Censor";
> +    rev = "v${version}";

fixed :)
