From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/util-linux: add tests
Date: Wed, 29 Jul 2026 03:29:48 +0000
Message-ID: <470137.rc3670744439@nixpkgs.nixlore.dev>
In-Reply-To: <470137.rc2614275543@nixpkgs.nixlore.dev>
References: <470137@nixpkgs.nixlore.dev> <470137.rc2614275543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470137#discussion_r3670744439
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/util-linux.nix b/nixos/tests/util-linux.nix
> @@ -0,0 +1,105 @@
> [...]
> +    {
> +      networking.useDHCP = false;
> +
> +      networking.interfaces = lib.mkForce { };
> +
> +      environment.systemPackages = [
> +        (pkgs.writeShellScriptBin "util-linux-test" ''
> +          source ${util-linux-with-check.inputDerivation}

Thank you, yes, and absolutely
