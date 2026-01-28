From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gendarme: init at 0.6; init encoders
Date: Wed, 28 Jan 2026 17:16:20 +0000
Message-ID: <484748.rc2737680775@nixpkgs.nixlore.dev>
In-Reply-To: <484748.patch.dc6d98080e4e@nixpkgs.nixlore.dev>
References: <484748@nixpkgs.nixlore.dev> <484748.patch.dc6d98080e4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484748#discussion_r2737680775
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_marshal/default.nix b/pkgs/development/ocaml-modules/ppx_marshal/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  buildInputs = [
> +    gendarme
> +    gendarme-csv
> +    gendarme-ezjsonm
> +    gendarme-toml
> +    gendarme-yaml
> +    gendarme-yojson
> +    finalAttrs.passthru.deps.ppxlib

What's the reason for passthru.deps.ppxlib? I've not seen this syntax before, so I might just be missing something. Why not just inline ppxlib.override{ version ..}?
