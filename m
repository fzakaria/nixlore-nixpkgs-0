From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fast-depends: init at 3.0.7
Date: Wed, 23 Sep 2026 19:25:12 +0000
Message-ID: <558048.rc4086391525@nixpkgs.nixlore.dev>
In-Reply-To: <558048.rc4066156395@nixpkgs.nixlore.dev>
References: <558048@nixpkgs.nixlore.dev> <558048.rc4066156395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558048#discussion_r4086391525
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fast-depends/default.nix b/pkgs/development/python-modules/fast-depends/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  uv-build,
> +  anyio,
> +  typing-extensions,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "fast-depends";
> +  version = "3.0.7";
> +  pyproject = true;

Should be fixed now :)
