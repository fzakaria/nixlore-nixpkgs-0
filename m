From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ly: cleanup
Date: Mon, 26 Jan 2026 00:23:37 +0000
Message-ID: <483770.rc2726054469@nixpkgs.nixlore.dev>
In-Reply-To: <483770.patch.c00f9638d5af@nixpkgs.nixlore.dev>
References: <483770@nixpkgs.nixlore.dev> <483770.patch.c00f9638d5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483770#discussion_r2726054469
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
> @@ -35,22 +40,32 @@ stdenv.mkDerivation (finalAttrs: {
>    postPatch = ''
>      ln -s ${
>        callPackage ./deps.nix {
> -        zig = zig_0_15;
> +        zig = zig;

```suggestion
        inherit zig;
```
