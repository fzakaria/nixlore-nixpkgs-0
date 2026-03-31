From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlx: 0.30.5 -> 0.31.1
Date: Tue, 31 Mar 2026 01:04:43 +0000
Message-ID: <504828.rc3012915564@nixpkgs.nixlore.dev>
In-Reply-To: <504828.patch.e195735749ce@nixpkgs.nixlore.dev>
References: <504828@nixpkgs.nixlore.dev> <504828.patch.e195735749ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504828#discussion_r3012915564
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -33,21 +33,22 @@ let
>    gguf-tools = fetchFromGitHub {
>      owner = "antirez";
>      repo = "gguf-tools";
> +    # mlx/io/CMakeLists.txt

is it supposed to mean anything?
