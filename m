From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{shiboken6{,-generator},pyside6}: enable strictDeps, structuredAttrs, fix cross
Date: Tue, 04 Aug 2026 21:27:52 +0000
Message-ID: <526288.rc3716310827@nixpkgs.nixlore.dev>
In-Reply-To: <526288.patch.0f922c3ea6f3@nixpkgs.nixlore.dev>
References: <526288@nixpkgs.nixlore.dev> <526288.patch.0f922c3ea6f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526288#discussion_r3716310827
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
> @@ -97,13 +97,14 @@ stdenv.mkDerivation (finalAttrs: {
>      python
>      pythonImportsCheckHook
>    ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ python.pkgs.qt6.qtwebengine ]

Same question...
