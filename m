From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 03 Aug 2026 21:14:22 +0000
Message-ID: <546306.rc3707726810@nixpkgs.nixlore.dev>
In-Reply-To: <546306.patch.57d07f5e7f8d@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev> <546306.patch.57d07f5e7f8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#discussion_r3707726810
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf-py-ext/default.nix b/pkgs/development/python-modules/protobuf-py-ext/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Native accelerator for the protobuf-py runtime";
> +    homepage = "https://github.com/bufbuild/protobuf-py";
> +    # The sdist declares no license; the source repository is Apache-2.0.
> +    license = lib.licenses.asl20;
> +    maintainers = [ ];

Missing a maintainer.
