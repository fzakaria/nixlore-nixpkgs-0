From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routersploit: fix build
Date: Tue, 18 Aug 2026 21:53:43 +0000
Message-ID: <553721.rc3808204833@nixpkgs.nixlore.dev>
In-Reply-To: <553721.rc3807972713@nixpkgs.nixlore.dev>
References: <553721@nixpkgs.nixlore.dev> <553721.rc3807972713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553721#discussion_r3808204833
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/routersploit/package.nix b/pkgs/by-name/ro/routersploit/package.nix
> @@ -25,7 +25,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>        pycryptodome
>        pysnmp
>        requests
> -      setuptools
> +      setuptools_80

Did not know `standard-pkg-resources` was a thing, thanks. fixed!
