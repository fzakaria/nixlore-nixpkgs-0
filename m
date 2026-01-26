From: "notalltim" <notalltim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.defaultTypeMerge: Fix for functors with no `wrapped` attr
Date: Mon, 26 Jan 2026 02:42:40 +0000
Message-ID: <476219.rc2726201574@nixpkgs.nixlore.dev>
In-Reply-To: <476219.rc2672609703@nixpkgs.nixlore.dev>
References: <476219@nixpkgs.nixlore.dev> <476219.rc2672609703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476219#discussion_r2726201574
X-GitHub-Login: notalltim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/default-type-merge-payload.nix b/lib/tests/modules/default-type-merge-payload.nix
> @@ -0,0 +1,32 @@
> +{ lib, options, ... }:
> +let
> +  foo =
> +    type:

I do not think I understood it properly. Thanks for the explanation!
