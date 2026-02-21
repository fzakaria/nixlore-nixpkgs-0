From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flower: init at 0.0.1
Date: Sat, 21 Feb 2026 22:39:00 +0000
Message-ID: <492868.rc2836754449@nixpkgs.nixlore.dev>
In-Reply-To: <492868.patch.4d29ff06b3ff@nixpkgs.nixlore.dev>
References: <492868@nixpkgs.nixlore.dev> <492868.patch.4d29ff06b3ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492868#discussion_r2836754449
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flower/package.nix b/pkgs/by-name/fl/flower/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +  pname = "flower";
> +  version = "0.0.1";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "jyn514";
> +    repo = "flower";
> +    rev = "dev";

Please use a specific tag or revision to retrieve a fixed source, because the dev will break the build (because of hash-mismatch).
