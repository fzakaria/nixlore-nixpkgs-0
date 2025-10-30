From: "Readf0x" <Readf0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-shimeji: init at 0.0.2-unstable-2025-10-28
Date: Thu, 30 Oct 2025 20:21:37 +0000
Message-ID: <456583.rc2479415128@nixpkgs.nixlore.dev>
In-Reply-To: <456583.rc2479375084@nixpkgs.nixlore.dev>
References: <456583@nixpkgs.nixlore.dev> <456583.rc2479375084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456583#discussion_r2479415128
X-GitHub-Login: Readf0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-shimeji/package.nix b/pkgs/by-name/wl/wl-shimeji/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pname = "wl-shimeji";
> +  version = "0.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "CluelessCatBurger";
> +    repo = "wl_shimeji";
> +    rev = "bf0150a313c3df271d249d3e14a17b48193f67e8";
> +    hash = "sha256-ag3MHyyfo+2yZxPSBZgBsVZ4a6nLSv1KMUcYS34lIiM=";

That version is significantly out of date, and there have been many fixes since. It appears as though the author of the repo has neglected to up the version. Anyways, there's no real reason to actually use the commit tagged with 0.0.2, since there's no degraded functionality on master.
