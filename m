From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numba-cuda: init at 0.30.4
Date: Fri, 18 Sep 2026 15:48:17 +0000
Message-ID: <560567.rc4048311623@nixpkgs.nixlore.dev>
In-Reply-To: <560567.rc3952133787@nixpkgs.nixlore.dev>
References: <560567@nixpkgs.nixlore.dev> <560567.rc3952133787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560567#discussion_r4048311623
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba-cuda/default.nix b/pkgs/development/python-modules/numba-cuda/default.nix
> @@ -0,0 +1,226 @@
> [...]
> +    owner = "NVIDIA";
> +    repo = "numba-cuda";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Wk5pf5gh7lUgai50KEazpfdyYu0k7dcDN7lhCJfjWEM=";
> +  };
> +
> +  postPatch =
> +    # `np.row_stack` was removed in numpy 2.5. Same fix as `numba`'s `numpy2.5.patch`.

Nope, tests break if I remove it :/
