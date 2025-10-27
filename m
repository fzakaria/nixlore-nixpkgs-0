From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchgha: init at 2.4.2
Date: Mon, 27 Oct 2025 23:04:57 +0000
Message-ID: <453872.rc2467366284@nixpkgs.nixlore.dev>
In-Reply-To: <453872.rc2462672478@nixpkgs.nixlore.dev>
References: <453872@nixpkgs.nixlore.dev> <453872.rc2462672478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453872#discussion_r2467366284
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchgha/package.nix b/pkgs/by-name/wa/watchgha/package.nix
> @@ -0,0 +1,43 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchPypi,
> +}:
> +with python3Packages;

Yes, that's one rule of thumb. But I'll say again, if most of the comparable packages here (and the documented examples) follow the `rec` pattern, then that's a better choice — consistency wins. As a project member and maintainer, I don't really understand the bike shedding on this simple PR.
