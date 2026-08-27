From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.36.3 -> 1.37.0
Date: Thu, 27 Aug 2026 10:32:29 +0000
Message-ID: <556989.rc3870903582@nixpkgs.nixlore.dev>
In-Reply-To: <556989.patch.e4ac98eb17f5@nixpkgs.nixlore.dev>
References: <556989@nixpkgs.nixlore.dev> <556989.patch.e4ac98eb17f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556989#discussion_r3870903582
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kubernetes/base.nix b/nixos/tests/kubernetes/base.nix
> @@ -84,7 +84,6 @@ let
>                # https://kubernetes.io/docs/reference/command-line-tools-reference/feature-gates/
>                featureGates = {
>                  AllowParsingUserUIDFromCertAuth = true;
> -                ClusterTrustBundle = false;

Is it possible to find another featureGate which is default enabled in 1.37, that we can disable for the test? Previously, we had problems with this, hence both the positive and negative test.
