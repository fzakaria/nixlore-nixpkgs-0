From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sat, 03 Aug 2024 00:03:30 +0000
Message-ID: <331833.rc1702411927@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2216544826@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2216544826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1702411927
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warpsharp/package.nix b/pkgs/by-name/wa/warpsharp/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "fp32 warpsharp for vaporsynth";
> +    homepage = "https://github.com/IFeelBloated/warpsharp";
> +    maintainers = with lib.maintainers; [ sigmanificient ];
> +    # no license, not sure what to put

This is yet another one of those with dubious files missing both copyright notice and license. I think it will just have to be marked as `unfree` until further ado.
