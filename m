From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.extension-helpers: 1.4.0 -> 1.5.0
Date: Sat, 24 Oct 2026 20:23:17 +0000
Message-ID: <568600.rc4368402265@nixpkgs.nixlore.dev>
In-Reply-To: <568600.patch.367c81f85453@nixpkgs.nixlore.dev>
References: <568600@nixpkgs.nixlore.dev> <568600.patch.367c81f85453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568600#discussion_r4368402265
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/extension-helpers/default.nix b/pkgs/development/python-modules/extension-helpers/default.nix
> @@ -14,14 +14,14 @@
>  
>  buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```
mind doing finalAttrs on this one too?
