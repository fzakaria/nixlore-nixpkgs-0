From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlgg: init at 20260721
Date: Fri, 13 Nov 2026 19:40:38 +0000
Message-ID: <546715.rc4567811183@nixpkgs.nixlore.dev>
In-Reply-To: <546715.patch.3df19157183f@nixpkgs.nixlore.dev>
References: <546715@nixpkgs.nixlore.dev> <546715.patch.3df19157183f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546715#discussion_r4567811183
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mybuild/default.nix b/pkgs/development/ocaml-modules/mybuild/default.nix
> @@ -0,0 +1,25 @@
> +{
> +  lib,
> +  buildDunePackage,
> +  fetchFromGitHub,
> +}:
> +
> +buildDunePackage (finalAttrs: {

i think this can be dropped https://github.com/ygrek/sqlgg/pull/308
