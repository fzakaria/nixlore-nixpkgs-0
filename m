From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meraki: 2.1.0 -> 2.2.0
Date: Mon, 20 Apr 2026 12:40:41 +0000
Message-ID: <504801.rc3110679271@nixpkgs.nixlore.dev>
In-Reply-To: <504801.rc3109268611@nixpkgs.nixlore.dev>
References: <504801@nixpkgs.nixlore.dev> <504801.rc3109268611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504801#discussion_r3110679271
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
> @@ -8,31 +8,37 @@
>    pytest,
>    requests,
>    setuptools,
> +  wheel,
>  }:
>  
>  buildPythonPackage rec {

I fixed this.
