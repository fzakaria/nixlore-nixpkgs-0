From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.aprslib: migrate to pyproject
Date: Tue, 09 Jun 2026 15:55:31 +0000
Message-ID: <528194.rc3382050242@nixpkgs.nixlore.dev>
In-Reply-To: <528194.rc3365735093@nixpkgs.nixlore.dev>
References: <528194@nixpkgs.nixlore.dev> <528194.rc3365735093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528194#discussion_r3382050242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aprslib/default.nix b/pkgs/development/python-modules/aprslib/default.nix
> @@ -25,6 +26,8 @@ buildPythonPackage rec {
>      })
>    ];
>  
> +  build-system = [ setuptools ];
> +
>    doCheck = false; # mox3 is disabled on python311

```suggestion
  doCheck = false; # mox3 is not packaged
```
