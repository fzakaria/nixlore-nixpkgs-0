From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atasm: 1.29 -> 1.30
Date: Sat, 18 Apr 2026 16:09:41 +0000
Message-ID: <503351.rc3105454609@nixpkgs.nixlore.dev>
In-Reply-To: <503351.patch.2d43a5fe9819@nixpkgs.nixlore.dev>
References: <503351@nixpkgs.nixlore.dev> <503351.patch.2d43a5fe9819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503351#discussion_r3105454609
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atasm/package.nix b/pkgs/by-name/at/atasm/package.nix
> @@ -7,20 +7,18 @@
>  
>  stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
update to use the [finalAttrs pattern](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes) (nit, feel free to disregard)
