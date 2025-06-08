From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sun, 08 Jun 2025 22:39:44 +0000
Message-ID: <331833.rc2134844673@nixpkgs.nixlore.dev>
In-Reply-To: <331833.patch.22443ed99e86@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.patch.22443ed99e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r2134844673
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-zip/package.nix b/pkgs/by-name/va/vapoursynth-zip/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/lib/vapoursynth
> +    mv $out/lib/libvszip.so $out/lib/vapoursynth
> +  '';
> +
> +  meta = {
> +    description = "VapourSynth Zig Image Process";
> +    homepage = "https://github.com/dnjulek/vapoursynth-zip";

```suggestion
    homepage = "https://github.com/dnjulek/vapoursynth-zip";
    changelog = "https://github.com/dnjulek/vapoursynth-zip/releases";
```
