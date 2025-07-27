From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flux-local: init at 7.7.0
Date: Sun, 27 Jul 2025 14:48:21 +0000
Message-ID: <428662.rc2234017339@nixpkgs.nixlore.dev>
In-Reply-To: <428662.patch.93424c829e1f@nixpkgs.nixlore.dev>
References: <428662@nixpkgs.nixlore.dev> <428662.patch.93424c829e1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428662#discussion_r2234017339
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flux-local/package.nix b/pkgs/by-name/fl/flux-local/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    # Requires network
> +    "test_oci_repository[oci_repo_dir0-release_dir0]"
> +    "test_test_hr[cluster]"
> +    "test_test_hr[cluster2]"
> +    "test_test_hr[cluster3]"
> +    "test_test_hr[cluster9]"
> +    "test_template[helm_repo_dir0-release_dir0]"
> +    # Test expects output to be "kustomize" for KUSTOMIZE_BIN, but we patched this to "/nix/store/.../bin/kustomize".

can you patch the test to work somehow?
