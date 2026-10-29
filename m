From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.chromadb: update dependencies
Date: Thu, 29 Oct 2026 18:30:54 +0000
Message-ID: <580508.rc4416357728@nixpkgs.nixlore.dev>
In-Reply-To: <580508.patch.fa1c99987423@nixpkgs.nixlore.dev>
References: <580508@nixpkgs.nixlore.dev> <580508.patch.fa1c99987423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580508#discussion_r4416357728
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -48,6 +44,8 @@
>  
>    # optional dependencies
>    chroma-hnswlib,
> +  fastapi,
> +  opentelemetry-instrumentation-fastapi,

Please split the PR into logical commits following the structure of your PR description. If something goes wrong later, it's easier to surgically revert commits.
