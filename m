From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncer: 0.19.3 -> 0.20.0
Date: Mon, 01 Sep 2025 06:13:46 +0000
Message-ID: <438244.rc2312980093@nixpkgs.nixlore.dev>
In-Reply-To: <438244.rc2310213875@nixpkgs.nixlore.dev>
References: <438244@nixpkgs.nixlore.dev> <438244.rc2310213875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438244#discussion_r2312980093
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
> @@ -29,36 +29,22 @@
> [...]
>      setuptools
>      setuptools-scm
>      wheel
>    ];
>  
> -  pythonRelaxDeps = [ "aiostream" ];
> -
>    propagatedBuildInputs = [

fixed in a commit (under your name) with all your cleanup suggestions. Thank you very much!
