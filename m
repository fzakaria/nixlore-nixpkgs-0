From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.*: convert all sha256 to hash in all fetchers, convert all rev to tag where possible
Date: Sat, 17 Oct 2026 21:29:44 +0000
Message-ID: <574698.rc4304587894@nixpkgs.nixlore.dev>
In-Reply-To: <574698.rc4304560962@nixpkgs.nixlore.dev>
References: <574698@nixpkgs.nixlore.dev> <574698.rc4304560962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574698#discussion_r4304587894
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage_0_14.nix b/pkgs/development/ocaml-modules/janestreet/janePackage_0_14.nix
> @@ -26,7 +26,7 @@ buildDunePackage (
>      src = fetchFromGitHub {
>        owner = "janestreet";
>        repo = pname;
> -      rev = "v${version}";
> +      tag = "v${version}";
>        sha256 = hash;

for janePackages we can ignore them for now

these build helpers needs to be changed https://github.com/nixos/nixpkgs/blob/d5044b2f9d93255da0bcb0b8d5ff778edd31795a/pkgs/development/ocaml-modules/janestreet/janePackage_0_17.nix#L4
