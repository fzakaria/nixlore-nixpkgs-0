From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.debugpy: 1.8.21 -> 1.8.22
Date: Wed, 07 Oct 2026 15:39:06 +0000
Message-ID: <564842.rc4208843021@nixpkgs.nixlore.dev>
In-Reply-To: <564842.patch.902384f2cd89@nixpkgs.nixlore.dev>
References: <564842@nixpkgs.nixlore.dev> <564842.patch.902384f2cd89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564842#discussion_r4208843021
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
> @@ -132,6 +132,8 @@ buildPythonPackage rec {
>    disabledTests = [
>      # hanging test (flaky)
>      "test_systemexit"
> +    # Test doesn't pass on hydra
> +    "test_conditional_breakpoint"

@fabaff do you have a link to a case where this failed in hydra? - I couldn't find an example
