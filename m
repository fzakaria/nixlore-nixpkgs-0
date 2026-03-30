From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aionanoleaf2: init at 1.0.2
Date: Mon, 30 Mar 2026 01:48:25 +0000
Message-ID: <502419.rc3007151273@nixpkgs.nixlore.dev>
In-Reply-To: <502419.patch.f18f9892d1aa@nixpkgs.nixlore.dev>
References: <502419@nixpkgs.nixlore.dev> <502419.patch.f18f9892d1aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502419#discussion_r3007151273
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aionanoleaf2/default.nix b/pkgs/development/python-modules/aionanoleaf2/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "1.0.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "loebi-ch";
> +    repo = "aionanoleaf2";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-ZiU6IafbnIkpu3RvpbteBszFEnsyDkca5e4WCRJStao=";

```suggestion
    hash = "sha256-ZiU6IafbnIkpu3RvpbteBszFEnsyDkca5e4WCRJStao=";
```
