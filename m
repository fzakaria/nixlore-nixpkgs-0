From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.skidl: fix build
Date: Sun, 12 Jul 2026 20:41:39 +0000
Message-ID: <535053.rc3567083132@nixpkgs.nixlore.dev>
In-Reply-To: <535053.patch.4646c3370431@nixpkgs.nixlore.dev>
References: <535053@nixpkgs.nixlore.dev> <535053.patch.4646c3370431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535053#discussion_r3567083132
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simp-sexp/default.nix b/pkgs/development/python-modules/simp-sexp/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    inherit version;
> +    hash = "sha256-/oX60pEHmrW8oYHCKCguJbwN9wdBwN7lk6Qha4eYC1o=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +  ];

```suggestion
  build-system = [ setuptools ];
```
`wheel` is uneeded here
