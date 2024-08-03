From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sat, 03 Aug 2024 00:08:20 +0000
Message-ID: <331833.rc1702413351@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2216544826@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2216544826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1702413351
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-awarpsharp2/package.nix b/pkgs/by-name/va/vapoursynth-awarpsharp2/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    ninja # resolves: Could not detect Ninja
> +  ];
> +
> +  meta = {
> +    description = "Sharpens by warping";
> +    homepage = "https://github.com/dubhater/vapoursynth-awarpsharp2";
> +    maintainers = with lib.maintainers; [ sigmanificient ];
> +    # no license, not sure what to put

ISC, see bottom of readme
