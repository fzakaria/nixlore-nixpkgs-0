From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_opencascade-occt:_7.8.1=E2=86=92_7.9.3?=
Date: Thu, 05 Feb 2026 20:14:03 +0000
Message-ID: <486359.rc2770964258@nixpkgs.nixlore.dev>
In-Reply-To: <486359.patch.32c29900453c@nixpkgs.nixlore.dev>
References: <486359@nixpkgs.nixlore.dev> <486359.patch.32c29900453c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486359#discussion_r2770964258
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonocc-core/default.nix b/pkgs/development/python-modules/pythonocc-core/default.nix
> @@ -17,25 +17,45 @@
> [...]
> +    version = "4.3.0";
> +    src = fetchFromGitHub {
> +      owner = "swig";
> +      repo = "swig";
> +      tag = "v4.3.0";
> +      hash = "sha256-hFHEE9wy8Lja9G396tI4fj4LhOkpPKJkDuy1L62AXr4=";
> +    };
> +  });

latest commit should be compatible with swig 4.2.1 .. 4.4.1, we don't need this override.
