From: "Filippo-Galli" <Filippo-Galli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pyro-ppl: 1.9.1 -> 1.9.2
Date: Tue, 06 Oct 2026 14:01:54 +0000
Message-ID: <570459.rc4196211593@nixpkgs.nixlore.dev>
In-Reply-To: <570459.rc4195626826@nixpkgs.nixlore.dev>
References: <570459@nixpkgs.nixlore.dev> <570459.rc4195626826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570459#discussion_r4196211593
X-GitHub-Login: Filippo-Galli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro-ppl/default.nix b/pkgs/development/python-modules/pyro-ppl/default.nix
> @@ -55,29 +59,54 @@ buildPythonPackage rec {
> [...]
> +    mkdir -p "$TORCH_EXTENSIONS_DIR"
> +  '';
> +
> +  # Packages for tests
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    ninja
> +    pytest-xdist # <- disable it to perform tests/perf

Resolved
