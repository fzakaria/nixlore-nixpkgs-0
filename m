From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sasview: 5.0.6 -> 6.1.1
Date: Fri, 19 Dec 2025 00:38:02 +0000
Message-ID: <449089.rc2633147717@nixpkgs.nixlore.dev>
In-Reply-To: <449089.rc2627309143@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev> <449089.rc2627309143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089#discussion_r2633147717
X-GitHub-Login: SuperSandro2000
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

Please don't follow upstream wrong usage of the attribute. We should only put things used by the build system here to make further improvements in the python builder not blocked by this.
