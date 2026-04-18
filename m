From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] tectonic{-unwrapped,}: 0.15.0 -> 0.16.9
Date: Sat, 18 Apr 2026 09:37:32 +0000
Message-ID: <509216.rc3104946277@nixpkgs.nixlore.dev>
In-Reply-To: <509216.patch.75ec8afea2e1@nixpkgs.nixlore.dev>
References: <509216@nixpkgs.nixlore.dev> <509216.patch.75ec8afea2e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509216#discussion_r3104946277
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/texpresso/package.nix b/pkgs/by-name/te/texpresso/package.nix
> @@ -48,36 +46,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    lib.optionals stdenv.hostPlatform.isDarwin [
> -      "-Wno-error=implicit-function-declaration"
> -    ]
> -  );
> -
>    installPhase = ''
>      runHook preInstall
>      install -Dm0755 -t "$out/bin/" "build/texpresso"

```suggestion
    install -Dm0755 -t "$out/bin/" "build/texpresso"
    install -Dm0755 -t "$out/bin/" "build/texpresso-xetex"
```
