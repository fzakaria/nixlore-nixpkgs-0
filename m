From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fast-depends: init at 3.0.7
Date: Wed, 23 Sep 2026 19:25:02 +0000
Message-ID: <558048.rc4086390162@nixpkgs.nixlore.dev>
In-Reply-To: <558048.rc4066161074@nixpkgs.nixlore.dev>
References: <558048@nixpkgs.nixlore.dev> <558048.rc4066161074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558048#discussion_r4086390162
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fast-depends/default.nix b/pkgs/development/python-modules/fast-depends/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildPythonPackage (finalAttrs: {
> +  pname = "fast-depends";
> +  version = "3.0.7";
> +  pyproject = true;
> +  src = fetchFromGitHub {
> +    owner = "Lancetnik";
> +    repo = "FastDepends";
> +    tag = "${finalAttrs.version}";

Should be fixed now :)
