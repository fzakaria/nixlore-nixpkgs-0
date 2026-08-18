From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Tue, 18 Aug 2026 16:29:11 +0000
Message-ID: <553241.rc3806007781@nixpkgs.nixlore.dev>
In-Reply-To: <553241.patch.1c4e6851bfe8@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.patch.1c4e6851bfe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3806007781
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/autofonce/default.nix b/pkgs/development/ocaml-modules/autofonce/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +}:
> +
> +buildDunePackage (finalAttrs: {
> +  pname = "autofonce";
> +  version = "0.9-unstable-2026-06-25";
> +
> +  minimalOCamlVersion = "4.10";
> +  strictDeps = true;

not needed for buildDunePackage
