From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Wed, 30 Sep 2026 23:08:59 +0000
Message-ID: <566996.rc4150171835@nixpkgs.nixlore.dev>
In-Reply-To: <566996.patch.6f1d70d86612@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev> <566996.patch.6f1d70d86612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#discussion_r4150171835
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossover/package.nix b/pkgs/by-name/cr/crossover/package.nix
> @@ -1,73 +1,395 @@
> [...]
> -
> -    runHook postInstall
> -  '';
> +  meta = {
> +    description = "Run your Windows® app on MacOS and Linux";
> +    homepage = "https://www.codeweavers.com/crossover";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = with lib.licenses; unfree;

```suggestion
    license = lib.licenses.unfree;
```
