From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.dedupe: init at 3.0.3
Date: Sun, 26 Oct 2025 23:48:24 +0000
Message-ID: <453792.rc2464172922@nixpkgs.nixlore.dev>
In-Reply-To: <453792.rc2463163880@nixpkgs.nixlore.dev>
References: <453792@nixpkgs.nixlore.dev> <453792.rc2463163880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453792#discussion_r2464172922
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/highered/default.nix b/pkgs/development/python-modules/highered/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  # tests
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage {
> +  pname = "highered";
> +  version = "0.2.1-unstable-2020-03-31";

I've also now used `unstableGitUpdater`
