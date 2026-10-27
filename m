From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wannier90: 3.1.0 -> 4.0.3 and quantum-espresso: 7.5 -> 7.6
Date: Tue, 27 Oct 2026 13:18:24 +0000
Message-ID: <576015.rc4389133056@nixpkgs.nixlore.dev>
In-Reply-To: <576015.patch.ef60e831b356@nixpkgs.nixlore.dev>
References: <576015@nixpkgs.nixlore.dev> <576015.patch.ef60e831b356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576015#discussion_r4389133056
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/quantum-espresso/default.nix b/pkgs/applications/science/chemistry/quantum-espresso/default.nix
> @@ -39,30 +38,39 @@ let
>        rev = "f72ab25fa4ea755c1b4b230ae8074b47d5509c70";
>        hash = "sha256-K1Z90xexsUvk4SdEb8FGryRal0GAFoLz3j1h/RT2nYw=";
>      };
> +
> +    wannier90 = fetchFromGitHub {

A one-line comment, on why this particular version, instead of  `wannier90` is used would be nice. (i.e. where does rev come from?)
