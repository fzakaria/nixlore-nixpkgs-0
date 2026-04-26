From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Sun, 26 Apr 2026 13:51:14 +0000
Message-ID: <477149.rc3143576104@nixpkgs.nixlore.dev>
In-Reply-To: <477149.patch.f8f04a972e3c@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.patch.f8f04a972e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r3143576104
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -237,29 +292,21 @@ the overrides for packages in the package set.
> [...]
> +let
> +  python = pkgs.python3.override {
> +    packageOverrides = self: super: {
> +      pandas = super.pandas.overridePythonAttrs (old: {
> +        version = "0.19.1";
> +        src = fetchPypi {
> +          pname = "pandas";
> +          inherit version;

Where is this `version` from?
