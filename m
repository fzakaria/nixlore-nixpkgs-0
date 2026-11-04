From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypdf: add Brotli extra
Date: Wed, 04 Nov 2026 14:39:31 +0000
Message-ID: <582482.rc4468918102@nixpkgs.nixlore.dev>
In-Reply-To: <582482.patch.737f666e0de2@nixpkgs.nixlore.dev>
References: <582482@nixpkgs.nixlore.dev> <582482.patch.737f666e0de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582482#discussion_r4468918102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
> @@ -57,7 +60,8 @@ buildPythonPackage (finalAttrs: {
>    ];
>  
>    optional-dependencies = rec {

```suggestion
  optional-dependencies = {
```
