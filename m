From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.iterm2: 2.13 -> 2.20, clean up
Date: Thu, 06 Aug 2026 23:01:21 +0000
Message-ID: <546474.rc3732315745@nixpkgs.nixlore.dev>
In-Reply-To: <546474.rc3661859271@nixpkgs.nixlore.dev>
References: <546474@nixpkgs.nixlore.dev> <546474.rc3661859271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546474#discussion_r3732315745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iterm2/default.nix b/pkgs/development/python-modules/iterm2/default.nix
> @@ -3,30 +3,29 @@
>    buildPythonPackage,
>    fetchPypi,
>    protobuf,
> +  setuptools,

pytest-asyncio is not required
