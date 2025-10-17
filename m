From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.dns:_10.1.0_=E2=86=92_10.2.1?=
Date: Fri, 17 Oct 2025 15:00:28 +0000
Message-ID: <452823.rc2440314350@nixpkgs.nixlore.dev>
In-Reply-To: <452823.patch.33cf42eaca05@nixpkgs.nixlore.dev>
References: <452823@nixpkgs.nixlore.dev> <452823.patch.33cf42eaca05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452823#discussion_r2440314350
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dns/default.nix b/pkgs/development/ocaml-modules/dns/default.nix
> @@ -18,13 +18,13 @@
>  
>  buildDunePackage rec {

I think we could start enforcing the `finalAttrs` pattern in ocaml pkgs now in reviews and migrating them in version bumps?
