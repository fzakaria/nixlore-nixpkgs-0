From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python313Packages.{trec-car-tools, flake8-builtins, unlzw3, warc3-wet, warc3-wet-clueweb, zlib-state, ir-datasets, flag-embedding, langchain-qdrant}: init
Date: Thu, 04 Sep 2025 12:57:58 +0000
Message-ID: <440120.rc2322044615@nixpkgs.nixlore.dev>
In-Reply-To: <440120.patch.75fb178d55cc@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev> <440120.patch.75fb178d55cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120#discussion_r2322044615
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trec-car-tools/default.nix b/pkgs/development/python-modules/trec-car-tools/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "trec_car"
> +  ];
> +
> +  meta = {
> +    description = "Tools for working with the TREC CAR dataset";
> +    homepage = "https://github.com/Gurjaka/trec-car-tools";

Note to reviewers: `rec-car.cs.unh.edu` seems down, note sure whether to document it
