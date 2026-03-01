From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mprime: 30.19b21 -> 31.04b02, modernize, add doc
Date: Sun, 01 Mar 2026 10:10:35 +0000
Message-ID: <495350.rc2868760488@nixpkgs.nixlore.dev>
In-Reply-To: <495350.patch.a8443ec60877@nixpkgs.nixlore.dev>
References: <495350@nixpkgs.nixlore.dev> <495350.patch.a8443ec60877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495350#discussion_r2868760488
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mprime/package.nix b/pkgs/by-name/mp/mprime/package.nix
> @@ -61,12 +65,17 @@ stdenv.mkDerivation rec {
> [...]
>  
>    installPhase = ''
>      install -Dm555 -t $out/bin ${srcDir}/mprime
> +
> +    install -Dm444 -t $out/${docDir} license.txt
> +    install -Dm444 -t $out/${docDir} readme.txt
> +    install -Dm444 -t $out/${docDir} stress.txt
> +    install -Dm444 -t $out/${docDir} undoc.txt

```suggestion
    install -Dm444 -t $out/${docDir} license.txt readme.txt stress.txt undoc.txt
```
Just a small nitpick
