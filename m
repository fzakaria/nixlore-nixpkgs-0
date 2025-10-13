From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.oui: init at 0-unstable-2025-10-08
Date: Mon, 13 Oct 2025 13:43:52 +0000
Message-ID: <451607.rc2426401844@nixpkgs.nixlore.dev>
In-Reply-To: <451607.patch.25efcfc90683@nixpkgs.nixlore.dev>
References: <451607@nixpkgs.nixlore.dev> <451607.patch.25efcfc90683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451607#discussion_r2426401844
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/opam-0install-cudf/default.nix b/pkgs/development/ocaml-modules/opam-0install-cudf/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ocaml-opam";
> +    repo = "opam-0install-cudf";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-TETfvR1Di4c8CylsKnMal/GfQcqMSr36o7511u1bYYs=";
> +  };
> +
> +  buildInputs = [

```suggestion
  propagatedBuildInputs = [
```
