From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cmdliner-stdlib: init at 1.0.1
Date: Tue, 18 Aug 2026 13:34:18 +0000
Message-ID: <553886.rc3804532138@nixpkgs.nixlore.dev>
In-Reply-To: <553886.patch.dafb1126315d@nixpkgs.nixlore.dev>
References: <553886@nixpkgs.nixlore.dev> <553886.patch.dafb1126315d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553886#discussion_r3804532138
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cmdliner-stdlib/default.nix b/pkgs/development/ocaml-modules/cmdliner-stdlib/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  cmdliner,
> +}:
> +
> +buildDunePackage (finalAttrs: {
> +  pname = "cmdliner-stdlib";
> +  version = "1.0.1";
> +
> +  minimalOCamlVersion = "4.08";

This line is not needed.
