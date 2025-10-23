From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tuliprox: init at 3.1.7
Date: Thu, 23 Oct 2025 05:12:57 +0000
Message-ID: <453861.rc2453939897@nixpkgs.nixlore.dev>
In-Reply-To: <453861.patch.aaa5f8f85e1e@nixpkgs.nixlore.dev>
References: <453861@nixpkgs.nixlore.dev> <453861.patch.aaa5f8f85e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453861#discussion_r2453939897
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tuliprox.nix b/nixos/tests/tuliprox.nix
> @@ -0,0 +1,19 @@
> +{ lib, pkgs, ... }:
> +{
> +  name = "tuliprox";

Maybe this test could be registered in the package's "passthru.tests"?
