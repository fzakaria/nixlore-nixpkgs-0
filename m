From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Mon, 17 Aug 2026 15:15:10 +0000
Message-ID: <553241.rc3797050824@nixpkgs.nixlore.dev>
In-Reply-To: <553241.rc3796341325@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.rc3796341325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3797050824
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/autofonce/default.nix b/pkgs/development/ocaml-modules/autofonce/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  ez_cmdliner,
> +  ansiterminal,
> +  crunch,
> +  toml,
> +}:
> +
> +let
> +  packages = [

Didn't do that for now, as it requires two different separators for different parts of the derivation. thoughts?
