From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meshcore: 2.3.0 -> 2.3.14
Date: Sun, 14 Jun 2026 22:28:08 +0000
Message-ID: <531691.rc3410358369@nixpkgs.nixlore.dev>
In-Reply-To: <531691.patch.4e1ed7f378bd@nixpkgs.nixlore.dev>
References: <531691@nixpkgs.nixlore.dev> <531691.patch.4e1ed7f378bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531691#discussion_r3410358369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meshcore/default.nix b/pkgs/development/python-modules/meshcore/default.nix
> @@ -20,24 +17,14 @@
> [...]
>    pyproject = true;
>  
> -  src = fetchFromGitHub {
> -    owner = "meshcore-dev";
> -    repo = "meshcore_py";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-Vz2LQaP44Yojf9h2rSBvKRjW99IOj7C5MxqQnIUoIRE=";
> +  src = fetchPypi {

We don't really wan to do that. Please use a commit rev for now.
