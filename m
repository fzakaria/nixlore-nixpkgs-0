From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: init at 2.12
Date: Mon, 06 Apr 2026 22:59:00 +0000
Message-ID: <473703.rc3042094515@nixpkgs.nixlore.dev>
In-Reply-To: <473703.rc3042059912@nixpkgs.nixlore.dev>
References: <473703@nixpkgs.nixlore.dev> <473703.rc3042059912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473703#discussion_r3042094515
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transformer-engine/default.nix b/pkgs/development/python-modules/transformer-engine/default.nix
> @@ -0,0 +1,272 @@
> [...]
> +    setuptools
> +  ]
> +  ++ optionals withJax [
> +    flax
> +    jax
> +  ]
> +  ++ optionals withPytorch [
> +    torch

Yes, I added a comment.
