From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.dedupe: init at 3.0.3
Date: Sun, 26 Oct 2025 21:49:19 +0000
Message-ID: <453792.rc2464125952@nixpkgs.nixlore.dev>
In-Reply-To: <453792.rc2463162928@nixpkgs.nixlore.dev>
References: <453792@nixpkgs.nixlore.dev> <453792.rc2463162928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453792#discussion_r2464125952
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhacrf-datamade/default.nix b/pkgs/development/python-modules/pyhacrf-datamade/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  # tests
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage {
> +  pname = "dedupe-pyhacrf";
> +  version = "0.2.8-unstable-2025-05-16";

I've requested one upstream in https://github.com/dedupeio/pyhacrf/issues/57
