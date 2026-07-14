From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.parsnip: fix Numpy 2.5 error
Date: Tue, 14 Jul 2026 12:40:25 +0000
Message-ID: <540990.rc3579010206@nixpkgs.nixlore.dev>
In-Reply-To: <540990.patch.8a8445ec5e05@nixpkgs.nixlore.dev>
References: <540990@nixpkgs.nixlore.dev> <540990.patch.8a8445ec5e05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540990#discussion_r3579010206
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsnip/default.nix b/pkgs/development/python-modules/parsnip/default.nix
> @@ -2,9 +2,15 @@
>    lib,
>    buildPythonPackage,
>    fetchFromGitHub,
> +
> +  # build-system

tbh, i don't see the value with these categories. They're subject to either bitrot or toil
