From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.etelemetry: fix build
Date: Thu, 26 Mar 2026 22:37:36 +0000
Message-ID: <501673.rc2998020758@nixpkgs.nixlore.dev>
In-Reply-To: <501673.rc2997880377@nixpkgs.nixlore.dev>
References: <501673@nixpkgs.nixlore.dev> <501673.rc2997880377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501673#discussion_r2998020758
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/etelemetry/default.nix b/pkgs/development/python-modules/etelemetry/default.nix
> @@ -9,22 +10,18 @@
> [...]
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-UaE5JQhv2AtzXKY7YD2/g6Kj1igKhmnY3zlf1P9B/iQ=";
>    };
>  
> -  postPatch = ''
> -    substituteInPlace setup.py --replace-fail "versioneer.get_version()" "'${version}'"
> -  '';
> -

Hmm, I can still see it in the diff 🤔
