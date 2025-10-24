From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312.pkgs.pyqtgraph: fix build with Qt 6.10
Date: Fri, 24 Oct 2025 19:03:20 +0000
Message-ID: <455146.rc2461697446@nixpkgs.nixlore.dev>
In-Reply-To: <455146.patch.3f1bc451cf2a@nixpkgs.nixlore.dev>
References: <455146@nixpkgs.nixlore.dev> <455146.patch.3f1bc451cf2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455146#discussion_r2461697446
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtgraph/default.nix b/pkgs/development/python-modules/pyqtgraph/default.nix
> @@ -3,15 +3,22 @@
> [...]
> +  # dependencies
>    scipy,
>    numpy,
> -  pyqt6,
>    pyopengl,
> +
> +  # tests
> +  pyqt6,

It's not really for tests only.
