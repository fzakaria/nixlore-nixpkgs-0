From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] atopile: 0.12.5 -> 0.15.9
Date: Fri, 13 Nov 2026 00:12:08 +0000
Message-ID: <532805.rc4558083158@nixpkgs.nixlore.dev>
In-Reply-To: <532805.patch.6e93d2c26d1c@nixpkgs.nixlore.dev>
References: <532805@nixpkgs.nixlore.dev> <532805.patch.6e93d2c26d1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532805#discussion_r4558083158
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
> @@ -46,36 +57,39 @@
> [...]
> -    owner = "atopile";
> -    repo = "atopile";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-/1vkYGG3OHyeFpzbvRoAxUtLQLePKE2jwQx8o/CTErQ=";
> +  src = fetchPypi {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-HGYDkFm6Hic69pZTF+aEtJ0beeUyW4/QKcmtL+Q7O1U=";
>    };

Why did you switch away from `fetchFromGitHub`?
