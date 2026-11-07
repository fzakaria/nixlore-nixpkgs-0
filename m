From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyreqwest: fix build with system libs
Date: Sat, 07 Nov 2026 16:58:36 +0000
Message-ID: <584288.rc4502877766@nixpkgs.nixlore.dev>
In-Reply-To: <584288.rc4500600905@nixpkgs.nixlore.dev>
References: <584288@nixpkgs.nixlore.dev> <584288.rc4500600905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584288#discussion_r4502877766
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyreqwest/default.nix b/pkgs/development/python-modules/pyreqwest/default.nix
> @@ -12,6 +12,9 @@
>    pytestCheckHook,
>    requests-toolbelt,
>    rustPlatform,
> +  pkg-config,
> +  aws-lc,
> +  pkgsHostTarget,

fixed.
