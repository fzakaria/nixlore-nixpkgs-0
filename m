From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ldapdomaindump: add pycryptodome runtime dep (fix NTLM on py3.13)
Date: Tue, 23 Sep 2025 16:20:30 +0000
Message-ID: <445275.rc2372851694@nixpkgs.nixlore.dev>
In-Reply-To: <445275.patch.d5cf02a3b2ca@nixpkgs.nixlore.dev>
References: <445275@nixpkgs.nixlore.dev> <445275.patch.d5cf02a3b2ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445275#discussion_r2372851694
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ldapdomaindump/default.nix b/pkgs/development/python-modules/ldapdomaindump/default.nix
> @@ -4,9 +4,9 @@
>    fetchFromGitHub,
>    dnspython,
>    ldap3,
> +  pycryptodome,
>    setuptools,
>  }:
> -

Please revert that change. Thanks.
