From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: fix primer3 metadata and genome-collector build
Date: Thu, 13 Aug 2026 11:19:15 +0000
Message-ID: <552235.rc3774858628@nixpkgs.nixlore.dev>
In-Reply-To: <552235.patch.8286dcca48f9@nixpkgs.nixlore.dev>
References: <552235@nixpkgs.nixlore.dev> <552235.patch.8286dcca48f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552235#discussion_r3774858628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/genome-collector/default.nix b/pkgs/development/python-modules/genome-collector/default.nix
> @@ -5,19 +5,28 @@
>    biopython,
>    fetchPypi,
>    proglog,
> +  setuptools,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "genome_collector";

```suggestion
  pname = "genome-collector";
```
