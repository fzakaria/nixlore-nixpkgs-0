From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athas: 0.7.2 -> 0.17.0
Date: Fri, 13 Nov 2026 18:52:06 +0000
Message-ID: <577692.rc4567317925@nixpkgs.nixlore.dev>
In-Reply-To: <577692.patch.e618572d3f28@nixpkgs.nixlore.dev>
References: <577692@nixpkgs.nixlore.dev> <577692.patch.e618572d3f28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577692#discussion_r4567317925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/athas/package.nix b/pkgs/by-name/at/athas/package.nix
> @@ -1,160 +1,154 @@
> [...]
>  
> -    makeWrapper $out/libexec/athas $out/bin/athas \
> -      --add-flags "--no-sandbox --ozone-platform=x11 --disable-vulkan --disable-features=Vulkan" \
> -      --prefix LD_LIBRARY_PATH : "$out/libexec:${lib.makeLibraryPath runtimeLibs}" \
> -      "''${gappsWrapperArgs[@]}"
> +    dontFixup = true;
> +    outputHash = "sha256-jplT9Y1ra4fS97HFbruai03MD77aP6Uimgm2rDLht+M=";
> +    outputHashAlgo = "sha256";

```suggestion
```
