From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ducc0: 0.41.0 -> 0.42.0
Date: Sat, 24 Oct 2026 13:39:21 +0000
Message-ID: <577569.rc4367291261@nixpkgs.nixlore.dev>
In-Reply-To: <577569.patch.24cd70371c6f@nixpkgs.nixlore.dev>
References: <577569@nixpkgs.nixlore.dev> <577569.patch.24cd70371c6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577569#discussion_r4367291261
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
> @@ -2,6 +2,7 @@
>    lib,
>    buildPythonPackage,
>    fetchFromGitLab,
> +  stdenv,

```suggestion
lib,
stdenv,
buildPythonPackage,
fetchFromGitLab,
```
nit
