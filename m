From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tw: init at 0-unstable-2026-06-23
Date: Sun, 05 Jul 2026 11:50:17 +0000
Message-ID: <537035.rc3524844562@nixpkgs.nixlore.dev>
In-Reply-To: <537035.rc3511426237@nixpkgs.nixlore.dev>
References: <537035@nixpkgs.nixlore.dev> <537035.rc3511426237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537035#discussion_r3524844562
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tw/default.nix b/pkgs/development/ocaml-modules/tw/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  fmt,
> +  lib,
> +  ocaml,
> +}:
> +
> +buildDunePackage (finalAttrs: {
> +  pname = "tw";
> +  version = "0.0.0+git20260623.594d35d-1";

Thank for the pointer. I changed the versions of `tw` and `cascade` according to this scheme.
