From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: 8.1.8 -> 8.2.2
Date: Mon, 28 Jul 2025 04:03:03 +0000
Message-ID: <428979.rc2234605340@nixpkgs.nixlore.dev>
In-Reply-To: <428979.patch.afcaebd6a9ff@nixpkgs.nixlore.dev>
References: <428979@nixpkgs.nixlore.dev> <428979.patch.afcaebd6a9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428979#discussion_r2234605340
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
> @@ -37,6 +37,10 @@ buildPythonPackage rec {
>    disabledTests = [
>      # test fails with filename normalization on zfs
>      "test_file_surrogates"
> +
> +    # AssertionError: Unexpected pager output in test case

[nitpick] The comment references issue #2899, but it would be helpful to include a brief description of why this test fails (e.g., 'fails due to pager output formatting changes') to provide context without requiring developers to visit the external issue.
```suggestion
    # AssertionError: Unexpected pager output in test case
    # Fails due to changes in pager output formatting.
```
