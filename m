From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unidic-lite: modernize and migrate to pyproject
Date: Sun, 24 May 2026 11:59:39 +0000
Message-ID: <522864.rc3294395771@nixpkgs.nixlore.dev>
In-Reply-To: <522864.patch.a7a576d5c52d@nixpkgs.nixlore.dev>
References: <522864@nixpkgs.nixlore.dev> <522864.patch.a7a576d5c52d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522864#discussion_r3294395771
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unidic-lite/default.nix b/pkgs/development/python-modules/unidic-lite/default.nix
> @@ -2,20 +2,20 @@
> [...]
>    src = fetchPypi {
> -    inherit pname version;
> +    inherit (finalAttrs) pname version;
>      sha256 = "0idj4yp0sl27ylr2wzkybbh0wj7c843lp7cljw5d1m7xv5r4b7fv";
>    };
>  
> -  # no tests
> -  doCheck = false;

Same as other ones
