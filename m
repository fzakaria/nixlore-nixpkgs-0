From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.*: convert all sha256 to hash in all fetchers, convert all rev to tag where possible
Date: Sat, 17 Oct 2026 21:21:37 +0000
Message-ID: <574698.rc4304559387@nixpkgs.nixlore.dev>
In-Reply-To: <574698@nixpkgs.nixlore.dev>
References: <574698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574698#discussion_r4304559387
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage_0_12.nix b/pkgs/development/ocaml-modules/janestreet/janePackage_0_12.nix
> @@ -23,7 +23,7 @@ buildDunePackage (
>      src = fetchFromGitHub {
>        owner = "janestreet";
>        repo = pname;
> -      rev = "v${version}";
> +      tag = "v${version}";
>        sha256 = hash;
>      };

This one file got me curious, it seems not referenced over all nixpkgs!
