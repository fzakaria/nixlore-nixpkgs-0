From: "Filippo-Galli" <Filippo-Galli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pyro-ppl: 1.9.1 -> 1.9.2
Date: Tue, 06 Oct 2026 17:42:54 +0000
Message-ID: <570459.rc4198587443@nixpkgs.nixlore.dev>
In-Reply-To: <570459.rc4198254062@nixpkgs.nixlore.dev>
References: <570459@nixpkgs.nixlore.dev> <570459.rc4198254062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570459#discussion_r4198587443
X-GitHub-Login: Filippo-Galli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro-ppl/default.nix b/pkgs/development/python-modules/pyro-ppl/default.nix
> @@ -55,29 +58,52 @@ buildPythonPackage rec {
> [...]
> +    "tests/perf"
> +    "tests/test_examples.py::test_funsor" # disabled since some cases requires to download data
> +    "tests/test_examples.py::test_jit" # disabled since some cases requires to download data
> +    "tests/test_examples.py::test_cpu" # disabled since some cases requires to download data
> +    "tests/infer/test_autoguide.py" # disabled since required funsor
> +    "tests/infer/autoguide" # disabled since required funsor
> +    "tests/ops/test_gaussian.py::test_gaussian_funsor" # disabled since required funsor
> +  ];

I catch it now, thanks. From the Pyro CI, instead of taking the manually delete ones took directly the stage unit.
