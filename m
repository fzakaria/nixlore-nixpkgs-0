From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix Python 3.14 support, drop broken marker
Date: Mon, 17 Aug 2026 11:05:40 +0000
Message-ID: <551898.rc3795804359@nixpkgs.nixlore.dev>
In-Reply-To: <551898.rc3775258792@nixpkgs.nixlore.dev>
References: <551898@nixpkgs.nixlore.dev> <551898.rc3775258792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551898#discussion_r3795804359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix b/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
> @@ -44,6 +44,32 @@ buildPythonPackage (finalAttrs: {
>    # https://github.com/google/or-tools/commit/7f29b27840436e19b6530d5c7f23eeadd819bd3e
>    patches = [ ./pybind11.patch ];
>  
> +  # Backport of the Python 3.14 fixes from pybind/pybind11#5646 that are

We want a clean history, so please squash the 3rd commit into the 1st
