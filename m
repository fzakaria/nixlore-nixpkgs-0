From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlgg: init at 20260721
Date: Fri, 13 Nov 2026 19:42:48 +0000
Message-ID: <546715.rc4567831212@nixpkgs.nixlore.dev>
In-Reply-To: <546715.patch.b247fea8f5fc@nixpkgs.nixlore.dev>
References: <546715@nixpkgs.nixlore.dev> <546715.patch.b247fea8f5fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546715#discussion_r4567831212
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlgg/package.nix b/pkgs/by-name/sq/sqlgg/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  fetchFromGitHub,
> +}:
> +
> +ocamlPackages.buildDunePackage (finalAttrs: {
> +  pname = "sqlgg";
> +  version = "20260721";
> +
> +  src = fetchFromGitHub {

i think the current build will cause the output binary to have the incorrect version printed out, see if their release page have tbz you can fetch (there's %%VERSION%% template in the source)

e.g. https://github.com/ygrek/sqlgg/releases/download/20260721/sqlgg-20260721.tbz
