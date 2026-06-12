From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noctalia: init at 4.7.7-unstable-2026-06-11
Date: Fri, 12 Jun 2026 19:24:14 +0000
Message-ID: <530804.rc3405736777@nixpkgs.nixlore.dev>
In-Reply-To: <530804.patch.16382d1eab98@nixpkgs.nixlore.dev>
References: <530804@nixpkgs.nixlore.dev> <530804.patch.16382d1eab98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530804#discussion_r3405736777
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  pname = "noctalia";
> +  version = "5.0.0-unstable-2026-06-11";

This should technically be `4.7.7-unstable-2026-06-11`, since the version before the date should be the last tag before the revision the package is fetching, if that makes sense.

But that would go away when v5.0.0 gets tagged of course
