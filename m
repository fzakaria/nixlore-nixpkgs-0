From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.skidl: fix build
Date: Sun, 12 Jul 2026 20:42:32 +0000
Message-ID: <535053.rc3567084585@nixpkgs.nixlore.dev>
In-Reply-To: <535053.patch.4646c3370431@nixpkgs.nixlore.dev>
References: <535053@nixpkgs.nixlore.dev> <535053.patch.4646c3370431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535053#discussion_r3567084585
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simp-sexp/default.nix b/pkgs/development/python-modules/simp-sexp/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    wheel
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "simp_sexp" ];
> +
> +  meta = {

Add the changelog:
```nix
changelog = "https://github.com/devbisme/simp_sexp/blob/v${finalAttrs.version}/HISTORY.md"
```
