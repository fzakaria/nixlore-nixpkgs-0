From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Tue, 25 Nov 2025 15:38:08 +0000
Message-ID: <452963.rc2560473807@nixpkgs.nixlore.dev>
In-Reply-To: <452963.patch.fc62fcb838e4@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev> <452963.patch.fc62fcb838e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#discussion_r2560473807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdrpp/package.nix b/pkgs/by-name/sd/sdrpp/package.nix
> @@ -48,57 +56,54 @@
> [...]
> -  # version qualifier
> -  git_rev = "4658a1ade6707dee6f2ae09ba9eb71097223ea93";
> -  git_hash = "sha256-UxYAcqOMPQYdUbL2636LpOGbCaxHjLiJhsH62s+0AZU=";
> -  git_date = "2025-10-09";
> -  version_number = "1.2.1";
> -
> -  version = "${version_number}-unstable-" + git_date;
> +  upstreamVersion = "1.2.1";

I would call this releaseVersion but details.
