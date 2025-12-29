From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localstack package improvements
Date: Mon, 29 Dec 2025 23:54:53 +0000
Message-ID: <464702.rc2651957444@nixpkgs.nixlore.dev>
In-Reply-To: <464702.patch.6ccee649739e@nixpkgs.nixlore.dev>
References: <464702@nixpkgs.nixlore.dev> <464702.patch.6ccee649739e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464702#discussion_r2651957444
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localstack/package.nix b/pkgs/by-name/lo/localstack/package.nix
> @@ -1,19 +1,22 @@
> [...]
> +  localstack,
> +  nix-update-script,
>    python3,
> -  fetchFromGitHub,
> +  testers,
>  }:
>  
>  python3.pkgs.buildPythonApplication rec {

It would be nice if you could change this to the more apropriate `python3Packages`:
- https://github.com/NixOS/nixpkgs/issues/211340
