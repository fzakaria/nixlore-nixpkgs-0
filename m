From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers: add jeyemwey; python3Packages.pysim: update; python3Packages.{pyosmocom,smpp-twisted3,cmd2_3}: init
Date: Mon, 26 Oct 2026 14:38:41 +0000
Message-ID: <579111.rc4378539490@nixpkgs.nixlore.dev>
In-Reply-To: <579111.patch.6a64a83b55d6@nixpkgs.nixlore.dev>
References: <579111@nixpkgs.nixlore.dev> <579111.patch.6a64a83b55d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579111#discussion_r4378539490
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyosmocom/default.nix b/pkgs/development/python-modules/pyosmocom/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  src = fetchFromGitea {
> +    domain = "gitea.osmocom.org";
> +    owner = "osmocom";
> +    repo = "pyosmocom";
> +    rev = version;
> +    hash = "sha256-9PRDUUjLSNloFLJBWNhH/yDZUNwFUGFb+Ayy6RDl/hI=";
> +    # 404 not found: https://gitea.osmocom.org/osmocom/pyosmocom/archive/refs/tags/0.0.9.tar.gz

Stale?
