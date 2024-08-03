From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sat, 03 Aug 2024 00:08:01 +0000
Message-ID: <331833.rc1702413261@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2216544826@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2216544826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1702413261
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-tedgemask/package.nix b/pkgs/by-name/va/vapoursynth-tedgemask/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    ninja # resolves: Could not detect Ninja
> +  ];
> +
> +  meta = {
> +    description = "Edge detection filter";
> +    homepage = "https://github.com/dubhater/vapoursynth-tedgemask";
> +    maintainers = with lib.maintainers; [ sigmanificient ];
> +    # no license, not sure what to put

gpl2Only, see bottom of readme
