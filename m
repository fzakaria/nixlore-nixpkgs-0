From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pyro-ppl: 1.9.1 -> 1.9.2
Date: Tue, 06 Oct 2026 17:08:10 +0000
Message-ID: <570459.rc4198246911@nixpkgs.nixlore.dev>
In-Reply-To: <570459.patch.fa04572db54e@nixpkgs.nixlore.dev>
References: <570459@nixpkgs.nixlore.dev> <570459.patch.fa04572db54e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570459#discussion_r4198246911
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro-ppl/default.nix b/pkgs/development/python-modules/pyro-ppl/default.nix
> @@ -55,29 +58,52 @@ buildPythonPackage rec {
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    ninja
> +    pytest-xdist
> +    scipy
> +    graphviz
> +    torchvision
> +  ];

```suggestion
  nativeCheckInputs = [
    graphviz
    ninja
    pytest-xdist
    pytestCheckHook
    scipy
  ];
```
