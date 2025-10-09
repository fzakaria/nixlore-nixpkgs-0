From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_abc-verifier:_unstable-2023-10-13_=E2=86=92_0.5?= =?utf-8?q?5?=
Date: Thu, 09 Oct 2025 10:33:51 +0000
Message-ID: <450176.rc2416331358@nixpkgs.nixlore.dev>
In-Reply-To: <450176.patch.c4ea0f97d276@nixpkgs.nixlore.dev>
References: <450176@nixpkgs.nixlore.dev> <450176.patch.c4ea0f97d276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450176#discussion_r2416331358
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minisat/package.nix b/pkgs/by-name/mi/minisat/package.nix
> @@ -6,17 +6,23 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "stp";
>      repo = "minisat";
> -    rev = "releases/${version}";
> -    sha256 = "14vcbjnlia00lpyv2fhbmw3wbc9bk9h7bln9zpyc3nwiz5cbjz4a";
> +    tag = "releases/${finalAttrs.version}";
> +    hash = "sha256:14vcbjnlia00lpyv2fhbmw3wbc9bk9h7bln9zpyc3nwiz5cbjz4a";

Wait, is this hash format available in Nix which is the minimal version declared for Nixpkgs?
