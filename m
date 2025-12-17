From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sasview: 5.0.6 -> 6.1.1
Date: Wed, 17 Dec 2025 23:49:16 +0000
Message-ID: <449089.rc2628995118@nixpkgs.nixlore.dev>
In-Reply-To: <449089.rc2627309143@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev> <449089.rc2627309143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089#discussion_r2628995118
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/sasview/default.nix b/pkgs/applications/science/misc/sasview/default.nix
> @@ -1,49 +1,91 @@
> [...]
> +    hatchling
> +    hatch-build-scripts
> +    hatch-requirements-txt
> +    hatch-sphinx
> +    hatch-vcs
> +    pyside6
> +    sasdata
> +    sasmodels

I chose to follow the upstream's choice. It didn't make much difference.
