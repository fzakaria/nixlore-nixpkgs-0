From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduvpn-client: 4.6.0 -> 4.7.2
Date: Wed, 30 Sep 2026 11:05:56 +0000
Message-ID: <568572.rc4143871058@nixpkgs.nixlore.dev>
In-Reply-To: <568572.patch.0a64a69ff297@nixpkgs.nixlore.dev>
References: <568572@nixpkgs.nixlore.dev> <568572.patch.0a64a69ff297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568572#discussion_r4143871058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eduvpn-common/default.nix b/pkgs/development/python-modules/eduvpn-common/default.nix
> @@ -19,13 +18,9 @@ buildPythonPackage rec {
> [...]
>  
> -  propagatedBuildInputs = [
> -    libeduvpn-common
> -    setuptools
> -  ];
> -
> -  nativeCheckInputs = [ selenium ];
> +  propagatedBuildInputs = [ libeduvpn-common ];

```suggestion
  dependencies = [ libeduvpn-common ];
```
