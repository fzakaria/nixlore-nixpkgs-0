From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opam: 2.3.0 -> 2.4.1
Date: Fri, 18 Jul 2025 15:57:59 +0000
Message-ID: <426371.rc2216396810@nixpkgs.nixlore.dev>
In-Reply-To: <426371.patch.60c2f7ca95ff@nixpkgs.nixlore.dev>
References: <426371@nixpkgs.nixlore.dev> <426371.patch.60c2f7ca95ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426371#discussion_r2216396810
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/opam-repository/default.nix b/pkgs/development/ocaml-modules/opam-repository/default.nix
> @@ -3,14 +3,15 @@
> [...]
>  
>  buildDunePackage {
>    pname = "opam-repository";
>  
>    inherit (opam-format) src version;
>  
> -  propagatedBuildInputs = [ opam-format ];
> +  propagatedBuildInputs = [ opam-format, patch ];

```suggestion
  propagatedBuildInputs = [
    opam-format
    patch
  ];
```
