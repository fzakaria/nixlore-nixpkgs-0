From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {python3Packages.textual,tree-sitter.grammars}: unbreak
Date: Fri, 10 Oct 2025 01:51:06 +0000
Message-ID: <428417.rc2418324512@nixpkgs.nixlore.dev>
In-Reply-To: <428417.rc2418186213@nixpkgs.nixlore.dev>
References: <428417@nixpkgs.nixlore.dev> <428417.rc2418186213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428417#discussion_r2418324512
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
> @@ -15,17 +14,14 @@
> [...]
> -    owner = "tree-sitter";
> -    repo = "py-tree-sitter";
> -    rev = "9c78f3b8d10f81b97fbb2181c9333323d6375480";
> -    hash = "sha256-jPqTraGrYFXBlci4Zaleyp/NTQhvuI39tYWRckjnV2E=";
> -    fetchSubmodules = true;
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-q9la9lyi9Pfso1Y0M5HtZp52Tzd0i1NSlG8A9/x45zQ=";

Running tests again would be nice.
We can always go back to pypi if this is a problem again.
