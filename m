From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interval-tree: init at 3.1.1
Date: Fri, 19 Jun 2026 18:03:49 +0000
Message-ID: <533356.rc3443988606@nixpkgs.nixlore.dev>
In-Reply-To: <533356.rc3443941318@nixpkgs.nixlore.dev>
References: <533356@nixpkgs.nixlore.dev> <533356.rc3443941318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533356#discussion_r3443988606
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interval-tree/package.nix b/pkgs/by-name/in/interval-tree/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "interval-tree";
> +  version = "3.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "5cript";
> +    repo = "interval-tree";
> +    rev = "v${finalAttrs.version}";

resolved in c17ace085f032c65bab5b731bb6b334709045ef2
