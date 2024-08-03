From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sat, 03 Aug 2024 00:03:45 +0000
Message-ID: <331833.rc1702412014@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2216544826@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2216544826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1702412014
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vs-removegrain/package.nix b/pkgs/by-name/vs/vs-removegrain/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    ninja # resolves: Could not detect Ninja
> +  ];
> +
> +  meta = {
> +    description = "VapourSynth port of RemoveGrain and Repair plugins from Avisynth";
> +    homepage = "https://github.com/vapoursynth/vs-removegrain";
> +    maintainers = with lib.maintainers; [ sigmanificient ];
> +    # no license, not sure what to put

This one is weird. `cleanse.cpp` seems to be licensed under MIT, the major part under WTFPL, and `verticalcleaner.cpp` unmarked? Not sure we can assume anything about the last one, might be reasonable to mark as `unfree` until it's cleared up?
