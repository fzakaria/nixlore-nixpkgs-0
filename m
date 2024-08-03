From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sat, 03 Aug 2024 00:10:14 +0000
Message-ID: <331833.rc1702413951@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2216544826@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2216544826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1702413951
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rg/rgsf/package.nix b/pkgs/by-name/rg/rgsf/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "RGVS Single Precision";
> +    homepage = "https://github.com/IFeelBloated/RGSF";
> +    maintainers = with lib.maintainers; [ sigmanificient ];
> +    # no license, not sure what to put

This one also has a few unlicensed files, seemingly from the other dependency? Considering it's probably a fork, I guess `vsremove-grain` needs to be cleared up first? Or is it the other way around?
