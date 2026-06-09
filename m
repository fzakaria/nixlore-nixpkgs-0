From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclopts: 4.16.1 -> 4.17.0
Date: Tue, 09 Jun 2026 19:23:11 +0000
Message-ID: <530049.rc3383260808@nixpkgs.nixlore.dev>
In-Reply-To: <530049.patch.624be244f788@nixpkgs.nixlore.dev>
References: <530049@nixpkgs.nixlore.dev> <530049.patch.624be244f788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530049#discussion_r3383260808
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
> @@ -81,16 +81,7 @@ buildPythonPackage (finalAttrs: {
> [...]
> -    "test_behavior[fish-multi-positional-second]"
> -    "test_behavior[fish-equals-form-option-value]"
> -    "test_behavior[fish-multi-positional-third]"
> -  ]
> -  # https://github.com/BrianPugh/cyclopts/issues/821
> -  ++ lib.lists.optional (
> -    stdenv.hostPlatform.system == "aarch64-linux"
> -  ) "test_collection_option_repeats";

4.16.1 fixed these tests
