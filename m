From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.liger-kernel: init at 0.8.0
Date: Mon, 15 Jun 2026 14:17:54 +0000
Message-ID: <531922.rc3414160113@nixpkgs.nixlore.dev>
In-Reply-To: <531922.rc3413892725@nixpkgs.nixlore.dev>
References: <531922@nixpkgs.nixlore.dev> <531922.rc3413892725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531922#discussion_r3414160113
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/liger-kernel/default.nix b/pkgs/development/python-modules/liger-kernel/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  fetchFromGitHub,
> +  setuptools,
> +  setuptools-scm,
> +  torch,
> +  triton,
> +}:
> +
> +buildPythonPackage rec {

Thank you so much for the fixes. 🙏🏻 All applied.
