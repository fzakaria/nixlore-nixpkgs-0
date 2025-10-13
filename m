From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.impit: init at 0.7.1
Date: Mon, 13 Oct 2025 05:12:47 +0000
Message-ID: <451542.rc2425231356@nixpkgs.nixlore.dev>
In-Reply-To: <451542.patch.1f3ae303363f@nixpkgs.nixlore.dev>
References: <451542@nixpkgs.nixlore.dev> <451542.patch.1f3ae303363f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451542#discussion_r2425231356
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/impit/default.nix b/pkgs/development/python-modules/impit/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    hash = "sha256-LH3cDn16VWSNk8xYk7l5AvnmoMk3dgdi+LSjq6vcAns=";
> +  };
> +  RUSTFLAGS = "--cfg reqwest_unstable";
> +  nativeBuildInputs = [
> +    build
> +    hatchling
> +    setuptools
> +    maturin

Use `maturinBuildHook`.
