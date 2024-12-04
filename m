From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Wed, 04 Dec 2024 19:55:39 +0000
Message-ID: <331833.rc1870200251@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2479740738@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2479740738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1870200251
X-GitHub-Login: Pandapip1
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

```suggestion
    homepage = "https://github.com/IFeelBloated/warpsharp/releases";
```
