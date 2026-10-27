From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lolcrab: init at 0.4.1
Date: Tue, 27 Oct 2026 20:56:45 +0000
Message-ID: <579720.rc4394055124@nixpkgs.nixlore.dev>
In-Reply-To: <579720.patch.f4ba6839455b@nixpkgs.nixlore.dev>
References: <579720@nixpkgs.nixlore.dev> <579720.patch.f4ba6839455b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579720#discussion_r4394055124
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lolcrab/package.nix b/pkgs/by-name/lo/lolcrab/package.nix
> @@ -0,0 +1,17 @@
> +{
> +  pkgs,
> +  fetchFromGitHub,
> +}:
> +
> +pkgs.rustPlatform.buildRustPackage rec {

Instead of `rec`, it's preferred to use `finalAttrs`.

```suggestion
pkgs.rustPlatform.buildRustPackage (finalAttrs: {
```
