From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colibri2: init at 0.6
Date: Fri, 31 Jul 2026 05:32:53 +0000
Message-ID: <535648.rc3688270150@nixpkgs.nixlore.dev>
In-Reply-To: <535648.patch.bff4c7a9a9bd@nixpkgs.nixlore.dev>
References: <535648@nixpkgs.nixlore.dev> <535648.patch.bff4c7a9a9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535648#discussion_r3688270150
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mlcuddidl/default.nix b/pkgs/development/ocaml-modules/mlcuddidl/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ocaml,
> +  findlib,
> +  camlidl,
> +  m4,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ocaml${ocaml.version}-mlcuddidl";

```suggestion
  pname = "ocaml${ocaml.version}-cudd";
```

The library is called `cudd`, isn’t it?
