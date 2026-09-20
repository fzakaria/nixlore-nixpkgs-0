From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerion: mark as broken on darwin
Date: Sun, 20 Sep 2026 16:17:33 +0000
Message-ID: <565273.rc4057400370@nixpkgs.nixlore.dev>
In-Reply-To: <565273.patch.974311da07bd@nixpkgs.nixlore.dev>
References: <565273@nixpkgs.nixlore.dev> <565273.patch.974311da07bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565273#discussion_r4057400370
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerion/package.nix b/pkgs/by-name/ae/aerion/package.nix
> @@ -99,5 +99,6 @@ buildGoModule {
>      license = lib.licenses.asl20;
>      mainProgram = "aerion";
>      maintainers = with lib.maintainers; [ curious ];
> +    broken = stdenv.hostPlatform.isDarwin;

```suggestion
    # never built on darwin since first introduction in nixpkgs
    broken = stdenv.hostPlatform.isDarwin;
```
