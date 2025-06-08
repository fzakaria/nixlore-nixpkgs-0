From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sun, 08 Jun 2025 01:58:15 +0000
Message-ID: <331833.rc2134335231@nixpkgs.nixlore.dev>
In-Reply-To: <331833.rc1870200251@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.rc1870200251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r2134335231
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warpsharp/package.nix b/pkgs/by-name/wa/warpsharp/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    install -Dm755 warpsharp.so -t $out/lib/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "fp32 warpsharp for vaporsynth";
> +    homepage = "https://github.com/IFeelBloated/warpsharp";

I dont think this change make sense?
