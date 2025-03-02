From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sun, 02 Mar 2025 11:27:09 +0000
Message-ID: <331833.rc1976604064@nixpkgs.nixlore.dev>
In-Reply-To: <331833.rc1870213940@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.rc1870213940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1976604064
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vsmasktools/default.nix b/pkgs/development/python-modules/vsmasktools/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  dependencies = [
> +    vapoursynth
> +    vstools
> +    vskernels
> +    vsexprtools
> +    vsrgtools
> +  ];
> +

All Python modules already have a pypi-based update script, I think.
