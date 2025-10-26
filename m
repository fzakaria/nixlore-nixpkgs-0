From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.dedupe: init at 3.0.3
Date: Sun, 26 Oct 2025 23:14:51 +0000
Message-ID: <453792.rc2464158582@nixpkgs.nixlore.dev>
In-Reply-To: <453792.rc2463163880@nixpkgs.nixlore.dev>
References: <453792@nixpkgs.nixlore.dev> <453792.rc2463163880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453792#discussion_r2464158582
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

It has no tags, "0.2.1" is from https://github.com/dedupeio/highered/blob/5e6e505e182ff91b1620535a491ad4a3d98ef71e/setup.py#L14, "2020-03-31" is the date of the latest commit
