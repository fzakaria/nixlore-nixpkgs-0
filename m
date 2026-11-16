From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Mon, 16 Nov 2026 11:53:59 +0000
Message-ID: <586824.rc4585376485@nixpkgs.nixlore.dev>
In-Reply-To: <586824.patch.4843976adf07@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.patch.4843976adf07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4585376485
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
> @@ -40,65 +44,78 @@
> [...]
>      scipy
>      sigima
> +    sigimax
>      uvicorn
>    ]
>    ++ finalAttrs.passthru.optional-dependencies.qt
> -  # required for `bin/datalab-{demo,tests}`
> -  ++ finalAttrs.passthru.optional-dependencies.test;

Please remove `optional-dependencies.test` in a separate commit, before the version bump commit, like you did in another package of this PR.
