From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages: do not export lib functions from pkgs
Date: Thu, 30 Oct 2025 16:05:09 +0000
Message-ID: <455775.rc2478683719@nixpkgs.nixlore.dev>
In-Reply-To: <455775.patch.03bb7d81954d@nixpkgs.nixlore.dev>
References: <455775@nixpkgs.nixlore.dev> <455775.patch.03bb7d81954d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455775#discussion_r2478683719
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -14,10 +14,15 @@
>  # where said tests are unsupported.
>  # Example callTest that just extracts the derivation from the test:
>  #   callTest = t: t.test;
> -
> -with pkgs.lib;

Very glad to see this top-level `with` disappear.
