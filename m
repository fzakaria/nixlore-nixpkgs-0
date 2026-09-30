From: "hey2022" <hey2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkslides: init at 2.0.21
Date: Wed, 30 Sep 2026 18:34:21 +0000
Message-ID: <568383.rc4148023461@nixpkgs.nixlore.dev>
In-Reply-To: <568383.patch.a415b6cd3392@nixpkgs.nixlore.dev>
References: <568383@nixpkgs.nixlore.dev> <568383.patch.a415b6cd3392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568383#discussion_r4148023461
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkslides/package.nix b/pkgs/by-name/mk/mkslides/package.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +
> +python3Packages.buildPythonApplication rec {

Can you use finalAttrs here instead of rec
```nix
python3Packages.buildPythonApplication (finalAttrs: {
```
