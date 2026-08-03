From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 03 Aug 2026 21:14:58 +0000
Message-ID: <546306.rc3707730324@nixpkgs.nixlore.dev>
In-Reply-To: <546306.patch.f4e22d09baba@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev> <546306.patch.f4e22d09baba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#discussion_r3707730324
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf-py/default.nix b/pkgs/development/python-modules/protobuf-py/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  # protobuf-py-ext's own pythonImportsCheck is what guards that.
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Idiomatic Protocol Buffers for Python";
> +    homepage = "https://github.com/bufbuild/protobuf-py";
> +    license = lib.licenses.asl20;
> +    maintainers = [ ];

same
