From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patroni: cleanup and split deps into optional-dependencies (among other pre-requisite items)
Date: Mon, 19 Jan 2026 10:12:42 +0000
Message-ID: <480738.rc2704106674@nixpkgs.nixlore.dev>
In-Reply-To: <480738.patch.cd28ed9229db@nixpkgs.nixlore.dev>
References: <480738@nixpkgs.nixlore.dev> <480738.patch.cd28ed9229db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480738#discussion_r2704106674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/patroni/package.nix b/pkgs/by-name/pa/patroni/package.nix
> @@ -1,55 +1,83 @@
> [...]
> +  # distributed configuration stores
> +  enableConsul ? true,
> +  enableEtcd ? true,
> +  enableEtcd3 ? true,
> +  enableExhibitor ? true,
> +  enableKubernetes ? true,
> +  enableRaft ? true,
> +  enableZookeeper ? true,

I much rather would like to have a generic input where any of the optional-dependencies can be added to avoid collecting so many flags.
