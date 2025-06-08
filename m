From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sun, 08 Jun 2025 22:41:05 +0000
Message-ID: <331833.rc2134844987@nixpkgs.nixlore.dev>
In-Reply-To: <331833.patch.771833315302@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.patch.771833315302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r2134844987
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-akarin/package.nix b/pkgs/by-name/va/vapoursynth-akarin/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildInputs = [
> +    llvmPackages_12.libllvm
> +    vapoursynth
> +    libxml2
> +  ];
> +
> +  meta = {
> +    description = "Enhanced LLVM-based std.Expr plugin for vapoursynth";

Missing homepage and platforms.
```suggestion
    description = "Enhanced LLVM-based std.Expr plugin for vapoursynth";
    homepage = "https://github.com/AkarinVS/vapoursynth-plugin";
    changelog = "https://github.com/AkarinVS/vapoursynth-plugin/releases";
    platforms = lib.platforms.all; # I assume?
```
