From: "Marv963" <Marv963@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ldapdomaindump: add pycryptodome runtime dep (fix NTLM on py3.13)
Date: Tue, 23 Sep 2025 17:31:11 +0000
Message-ID: <445275.rc2373017294@nixpkgs.nixlore.dev>
In-Reply-To: <445275.rc2372851694@nixpkgs.nixlore.dev>
References: <445275@nixpkgs.nixlore.dev> <445275.rc2372851694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445275#discussion_r2373017294
X-GitHub-Login: Marv963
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

Thanks a lot for the review!
You meant the whitespace change, right?
I’ve fixed it, thanks!
