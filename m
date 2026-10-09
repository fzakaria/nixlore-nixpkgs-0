From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qiskit*: unbreak, update, add maintainer
Date: Fri, 09 Oct 2026 21:24:01 +0000
Message-ID: <571099.rc4234664622@nixpkgs.nixlore.dev>
In-Reply-To: <571099.patch.1d1a508cd17b@nixpkgs.nixlore.dev>
References: <571099@nixpkgs.nixlore.dev> <571099.patch.1d1a508cd17b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571099#discussion_r4234664622
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-constraint2/default.nix b/pkgs/development/python-modules/python-constraint2/default.nix
> @@ -12,15 +12,15 @@
>    pep440,
>  }:
>  
> -buildPythonPackage rec {
> -  pname = "python-constraint";
> +buildPythonPackage (finalAttrs: {
> +  pname = "python-constraint2";

Can you also rename the package to match this? Please add an alias at the old name as well.
