From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cudd: init at 0.1.3
Date: Mon, 02 Mar 2026 20:33:51 +0000
Message-ID: <494805.rc2874546315@nixpkgs.nixlore.dev>
In-Reply-To: <494805.patch.dd51f3e0fc59@nixpkgs.nixlore.dev>
References: <494805@nixpkgs.nixlore.dev> <494805.patch.dd51f3e0fc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494805#discussion_r2874546315
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cudd/default.nix b/pkgs/development/ocaml-modules/cudd/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +buildDunePackage (finalAttrs: {
> +  pname = "cudd";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitLab {
> +    domain = "git.frama-c.com/pub";
> +    owner = "codex";

```suggestion
    domain = "git.frama-c.com";
    owner = "pub/codex";
```
