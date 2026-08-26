From: "NelsonVides" <NelsonVides@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add missing types from the referenced compression configs
Date: Wed, 26 Aug 2026 08:47:30 +0000
Message-ID: <547038.rc3861082875@nixpkgs.nixlore.dev>
In-Reply-To: <547038.rc3741322406@nixpkgs.nixlore.dev>
References: <547038@nixpkgs.nixlore.dev> <547038.rc3741322406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547038#discussion_r3861082875
X-GitHub-Login: NelsonVides
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-compression.nix b/nixos/tests/nginx-compression.nix
> @@ -0,0 +1,79 @@
> +{ lib, ... }:
> +let
> +  # Extensions that services.nginx.defaultMimeTypes maps to a type
> +  # recommendedGzipSettings is expected to compress. The types themselves are
> +  # deliberately not pinned here: what matters is that whatever nginx labels
> +  # these responses with ends up covered by compressMimeTypes.

Done 👌🏽
