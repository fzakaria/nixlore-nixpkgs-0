From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream-plugins: run the test suite as a NixOS VM test
Date: Mon, 05 Oct 2026 21:35:24 +0000
Message-ID: <567698.rc4189077552@nixpkgs.nixlore.dev>
In-Reply-To: <567698.patch.56eb121e1ec0@nixpkgs.nixlore.dev>
References: <567698@nixpkgs.nixlore.dev> <567698.patch.56eb121e1ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567698#discussion_r4189077552
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildstream-plugins.nix b/nixos/tests/buildstream-plugins.nix
> @@ -0,0 +1,94 @@
> [...]
> +    "track.py::test_track_include_junction"
> +    "track.py::test_track_junction_included"
> +    "workspace.py::test_open"
> +
> +    # Genuinely needs network access (fetches a base container image from
> +    # bst-integration-test-images.ams3.cdn.digitaloceanspaces.com), which
> +    # isn't available in the Nix build sandbox; only reachable at all now
> +    # because real FUSE support lets `HAVE_SANDBOX` come out true.

I think these comments are way too verbose
