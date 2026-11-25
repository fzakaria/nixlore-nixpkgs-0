From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pip: unvendor dependencies
Date: Wed, 25 Nov 2026 16:53:34 +0000
Message-ID: <580509.rc4698046809@nixpkgs.nixlore.dev>
In-Reply-To: <580509.patch.9db53d1df765@nixpkgs.nixlore.dev>
References: <580509@nixpkgs.nixlore.dev> <580509.patch.9db53d1df765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580509#discussion_r4698046809
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
> @@ -89,6 +89,8 @@ buildPythonPackage (finalAttrs: {
>      "test_no_candidates"
>      "test_no_candidates_pre"
>      "test_failure_of_legacy_resolver_prompts_for_backtracking"
> +    # Fails due to dprecation warnings that are different when pip modules are devendored
> +    "test_no_warnings"

This should be in a separate commit.
