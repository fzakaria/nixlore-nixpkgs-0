From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Tue, 18 Aug 2026 15:54:51 +0000
Message-ID: <553241.rc3805738408@nixpkgs.nixlore.dev>
In-Reply-To: <553241.patch.7504fecc91f9@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.patch.7504fecc91f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3805738408
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix b/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix
> @@ -7,7 +7,7 @@
>  }:
>  buildDunePackage {
>    pname = "ocamlformat-mlx";
> -  minimalOcamlVersion = "4.08";
> +  minimalOCamlVersion = "4.08";

This is so subtle that one should set up a eval trap for that
