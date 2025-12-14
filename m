From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rank-bm25: fix src.repo, replace src.rev with src.tag
Date: Sun, 14 Dec 2025 03:20:53 +0000
Message-ID: <470475.rc2616683422@nixpkgs.nixlore.dev>
In-Reply-To: <470475.patch.c3a86553c58f@nixpkgs.nixlore.dev>
References: <470475@nixpkgs.nixlore.dev> <470475.patch.c3a86553c58f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470475#discussion_r2616683422
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rank-bm25/default.nix b/pkgs/development/python-modules/rank-bm25/default.nix
> @@ -16,8 +16,8 @@ buildPythonPackage {
>    # Pypi source package doesn't contain tests
>    src = fetchFromGitHub {
>      owner = "dorianbrown";
> -    repo = "rank-bm25";
> -    rev = version;
> +    repo = "rank_bm25";
> +    tag = version;
>      hash = "sha256-+BxQBflMm2AvCLAFFj52Jpkqn+KErwYXU1wztintgOg=";

You said fix src.hash but hash didn't change
