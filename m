From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Tue, 18 Aug 2026 18:23:01 +0000
Message-ID: <553241.rc3806787461@nixpkgs.nixlore.dev>
In-Reply-To: <553241.patch.88de0c3bf459@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.patch.88de0c3bf459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3806787461
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/goblint-cil/default.nix b/pkgs/development/ocaml-modules/goblint-cil/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  # Currently broken, doesn't properly pass all tests, fails with many compile errors
> +  doCheck = false;
> +  nativeCheckInputs = [
> +    perl
> +  ];
> +
> +  meta = {
> +    description = "A front-end for the C programming language that facilitates program analysis and transformation";

```suggestion
    description = "Front-end for the C programming language that facilitates program analysis and transformation";
```
