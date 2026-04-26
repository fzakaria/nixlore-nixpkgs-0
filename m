From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Sun, 26 Apr 2026 20:58:13 +0000
Message-ID: <513735.rc3144156279@nixpkgs.nixlore.dev>
In-Reply-To: <513735@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#discussion_r3144156279
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth-cli/default.nix b/pkgs/development/python-modules/unsloth-cli/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +
> +  disabled = pythonAtLeast "3.14";
> +
> +  src = fetchPypi {
> +    pname = "unsloth";
> +    inherit (finalAttrs) version;
> +    hash = "sha256-35+IMV/WHVi0iGnOxtfSZNKo0+0ZlNVlbNtA5tXw9sE=";
> +  };

Have you tried using `fetchFromGitHub`?
