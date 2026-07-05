From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tw: init at 0-unstable-2026-06-23
Date: Sun, 05 Jul 2026 12:10:39 +0000
Message-ID: <537035.rc3524869868@nixpkgs.nixlore.dev>
In-Reply-To: <537035.rc3511151496@nixpkgs.nixlore.dev>
References: <537035@nixpkgs.nixlore.dev> <537035.rc3511151496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537035#discussion_r3524869868
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/alcobar/default.nix b/pkgs/development/ocaml-modules/alcobar/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "0.3.1";
> +  minimalOCamlVersion = "4.10";
> +  __structuredAttrs = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/samoht/alcobar/releases/download/v${finalAttrs.version}/alcobar-${finalAttrs.version}.tbz";
> +    hash = "sha256-V2UnvLrtf+XXkp7uFlrIpxg6+fZqwhCS/J7C3Nw+eVU=";
> +  };

As I learned from @vbgl in his feedback to my previous PRs, for OCaml packages the officially released `*.tbz` archives, if they are provided by upstream, are always preferable over `fetchFromGitHub`. See also:

* https://github.com/NixOS/nixpkgs/pull/474699#discussion_r2650472234
* `https://github.com/NixOS/nixpkgs/pull/474699#discussion_r2650472234`
