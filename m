From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Fri, 24 Jul 2026 02:19:19 +0000
Message-ID: <513735.rc3642542151@nixpkgs.nixlore.dev>
In-Reply-To: <513735.patch.36707e871e04@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev> <513735.patch.36707e871e04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#discussion_r3642542151
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -101,6 +101,19 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
>          --replace-fail "include(\''${PROJECT_SOURCE_DIR}/unittest/googletest.cmake)" ""\
>          --replace-fail "include(GoogleTest)" "find_package(GTest REQUIRED)"
>      ''
> +    # all substitutes are gated by apple/darwin in soure code
> +    # seems like apple sdk versioning in nix vs theirs

Spelling/wording in the comment: "soure" -> "source" and capitalize Apple/Darwin consistently.
