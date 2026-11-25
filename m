From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg_25_experimental: init at 2.5.24
Date: Wed, 25 Nov 2026 17:57:43 +0000
Message-ID: <515601.rc4698822371@nixpkgs.nixlore.dev>
In-Reply-To: <515601.patch.ec6a1ac48b67@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev> <515601.patch.ec6a1ac48b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601#discussion_r4698822371
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnupg_25_experimental/package.nix b/pkgs/by-name/gn/gnupg_25_experimental/package.nix
> @@ -0,0 +1,240 @@
> [...]
> +  # The main purpose of including these patches in Nixpkgs is to maintain
> +  # compatibility with OpenPGP.
> +  #
> +  freepgPatches = fetchFromGitLab {
> +    owner = "freepg";
> +    repo = "gnupg";
> +    # using rev until source-2.5.54-freepg exists
> +    rev = "d56bc949b726af0cec2d5fda35b7fc78701c414b";

Using https://gitlab.com/freepg/gnupg/-/commit/d56bc949b726af0cec2d5fda35b7fc78701c414b from main "update patch contexts for 2.5.23+" seems sensible, but note that freepg doesn't yet have patches for 2.5.24 tagged.
