From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Mon, 17 Aug 2026 12:29:13 +0000
Message-ID: <553241.rc3796345546@nixpkgs.nixlore.dev>
In-Reply-To: <553241.rc3796341325@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.rc3796341325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3796345546
X-GitHub-Login: stepbrobd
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

im mentioning this bc i remember for a few downstream packaging in my repo, i had to do similar stuff like what you have here...
