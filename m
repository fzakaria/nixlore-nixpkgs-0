From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Tue, 06 Aug 2024 12:01:00 +0000
Message-ID: <331833.rc1705413187@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2221101023@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2221101023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1705413187
X-GitHub-Login: snaakey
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
> +    license = lib.license.unfree; # unclear license

```suggestion
    license = lib.licenses.unfree; # unclear license
```
