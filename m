From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cattrs: 25.3.0 -> 26.1.0
Date: Mon, 29 Jun 2026 07:33:07 +0000
Message-ID: <534685.rc3489997216@nixpkgs.nixlore.dev>
In-Reply-To: <534685.rc3489152095@nixpkgs.nixlore.dev>
References: <534685@nixpkgs.nixlore.dev> <534685.rc3489152095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534685#discussion_r3489997216
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cattrs/default.nix b/pkgs/development/python-modules/cattrs/default.nix
> @@ -54,6 +55,7 @@ buildPythonPackage rec {
>      pytest-xdist
>      pytestCheckHook
>      pyyaml
> +    tomli-w

Ah sorry; I misunderstood you. Yes, it should be there, let me fix that.
