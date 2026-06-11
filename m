From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.odep: add (0.2.2)
Date: Thu, 11 Jun 2026 13:27:44 +0000
Message-ID: <525689.rc3396250214@nixpkgs.nixlore.dev>
In-Reply-To: <525689@nixpkgs.nixlore.dev>
References: <525689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525689#discussion_r3396250214
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/odep/default.nix b/pkgs/development/ocaml-modules/odep/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  buildDunePackage,
> +  ocamlPackages,
> +}:
> +buildDunePackage (finalAttrs: {
> +  pname = "odep";
> +  version = "4.5.0";

```suggestion
  version = "0.2.2";
```
