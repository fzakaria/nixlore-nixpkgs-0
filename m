From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wcwidth: 0.8.2 -> 0.9.2
Date: Sat, 03 Oct 2026 11:48:44 +0000
Message-ID: <569421.rc4173018057@nixpkgs.nixlore.dev>
In-Reply-To: <569421.patch.bc640ae50856@nixpkgs.nixlore.dev>
References: <569421@nixpkgs.nixlore.dev> <569421.patch.bc640ae50856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569421#discussion_r4173018057
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wcwidth/default.nix b/pkgs/development/python-modules/wcwidth/default.nix
> @@ -2,30 +2,39 @@
> [...]
> +  build-system = [ setuptools ];
>  
>    nativeCheckInputs = [
>      pytest-cov-stub
>      pytestCheckHook
>    ];
>  
> +  preCheck = ''

comment why its necessary
