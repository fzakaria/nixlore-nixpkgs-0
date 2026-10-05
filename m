From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream-plugins: run the test suite as a NixOS VM test
Date: Mon, 05 Oct 2026 21:34:29 +0000
Message-ID: <567698.rc4189069571@nixpkgs.nixlore.dev>
In-Reply-To: <567698.patch.56eb121e1ec0@nixpkgs.nixlore.dev>
References: <567698@nixpkgs.nixlore.dev> <567698.patch.56eb121e1ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567698#discussion_r4189069571
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildstream-plugins.nix b/nixos/tests/buildstream-plugins.nix
> @@ -0,0 +1,94 @@
> [...]
> +  # buildstream's own installed test fixtures. That copy is read-only here
> +  # too, since /nix/store is always read-only, so these still fail the same
> +  # way they do in the plain derivation check; tracked upstream at
> +  # https://github.com/apache/buildstream/issues/2196. Unrelated to FUSE.
> +  disabledTestPaths = [
> +    "tests/sources/cargo.py"
> +    "tests/sources/docker.py"
> +    "build_checkout.py::test_fetch_build_checkout"

Why are some of these test names and some test paths?
