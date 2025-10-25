From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312.pkgs.pyqtgraph: fix build with Qt 6.10
Date: Sat, 25 Oct 2025 17:02:13 +0000
Message-ID: <455146.rc2462950338@nixpkgs.nixlore.dev>
In-Reply-To: <455146.rc2461697446@nixpkgs.nixlore.dev>
References: <455146@nixpkgs.nixlore.dev> <455146.rc2461697446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455146#discussion_r2462950338
X-GitHub-Login: doronbehar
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

> It's not really for tests only.

OK, I wasn't sure about this one.
