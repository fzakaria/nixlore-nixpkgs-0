From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docling-mcp: 1.3.3 -> 3.2.0
Date: Sat, 04 Apr 2026 19:59:41 +0000
Message-ID: <506426.rc3035984661@nixpkgs.nixlore.dev>
In-Reply-To: <506426@nixpkgs.nixlore.dev>
References: <506426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506426#discussion_r3035984661
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalar-fastapi/default.nix b/pkgs/development/python-modules/scalar-fastapi/default.nix
> @@ -23,27 +18,24 @@
> [...]
> +  version = "1.8.1";
>    pyproject = true;
>  
> -  src = fetchPypi {
> -    pname = "scalar_fastapi";
> -    inherit version;
> -    hash = "sha256-XTzJbw84TTiLWKuldqkDuQfjyY2sqxM5ByIQ6UbE8DM=";
> +  src = fetchFromGitHub {

GitHub tags don't match the releases. I think that we should stick to PyPI as source.

Perhaps is upstream cooperative when it comes to changing the tag if you open an issue.
