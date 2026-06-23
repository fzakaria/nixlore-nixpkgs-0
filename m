From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.types-lxml: 2026.01.01 -> 2026.02.16, add dependency
Date: Tue, 23 Jun 2026 18:47:11 +0000
Message-ID: <507572.rc3462133228@nixpkgs.nixlore.dev>
In-Reply-To: <507572.rc3063656391@nixpkgs.nixlore.dev>
References: <507572@nixpkgs.nixlore.dev> <507572.rc3063656391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507572#discussion_r3462133228
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-revealtype-injector/default.nix b/pkgs/development/python-modules/pytest-revealtype-injector/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    inherit (finalAttrs) version;
> +    hash = "sha256-+KuSByu92K7bkdaTmef6qrjhzUvCKcuqL7O1cfubKuQ=";
> +  };
> +
> +  build-system = [ hatchling ];
> +
> +  dependencies = [
> +    pytest

But you also need to remove it from `dependencies`.
