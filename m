From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opam: 2.4.1 -> 2.5.0
Date: Mon, 01 Dec 2025 20:14:44 +0000
Message-ID: <465605.rc2578489579@nixpkgs.nixlore.dev>
In-Reply-To: <465605.patch.ee68d7c6eeae@nixpkgs.nixlore.dev>
References: <465605@nixpkgs.nixlore.dev> <465605.patch.ee68d7c6eeae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465605#discussion_r2578489579
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/oui/default.nix b/pkgs/development/ocaml-modules/oui/default.nix
> @@ -15,23 +15,27 @@
>  
>  buildDunePackage (finalAttrs: {
>    pname = "oui";
> -  version = "0-unstable-2025-10-08";
> -
> -  minimalOCamlVersion = "4.10";

What about keeping the attribute and updating its value to `"4.13"`?
