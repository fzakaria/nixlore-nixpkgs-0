From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python313Packages.{trec-car-tools, flake8-builtins, unlzw3, warc3-wet, warc3-wet-clueweb, zlib-state, ir-datasets, flag-embedding, langchain-qdrant}: init
Date: Thu, 04 Sep 2025 13:10:58 +0000
Message-ID: <440120.rc2322096542@nixpkgs.nixlore.dev>
In-Reply-To: <440120.patch.8efe6dc4f8c7@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev> <440120.patch.8efe6dc4f8c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120#discussion_r2322096542
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warc3-wet-clueweb/default.nix b/pkgs/development/python-modules/warc3-wet-clueweb/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "warc3-clueweb";
> +  version = "unstable-2020-12-07";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "gurjaka";
> +    repo = "warc3-clueweb";
> +    rev = "c9ccfe1b312924abee118528782fe11ea7a0701c";

You may want to have a release and use that
