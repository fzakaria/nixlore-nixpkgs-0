From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setproctitle: 1.3.6 -> 1.3.7
Date: Mon, 22 Sep 2025 04:39:33 +0000
Message-ID: <444696.rc2366700162@nixpkgs.nixlore.dev>
In-Reply-To: <444696.patch.daaa0f2d902e@nixpkgs.nixlore.dev>
References: <444696@nixpkgs.nixlore.dev> <444696.patch.daaa0f2d902e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444696#discussion_r2366700162
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setproctitle/default.nix b/pkgs/development/python-modules/setproctitle/default.nix
> @@ -5,31 +5,35 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-yfMrlscAuzhPM/fPB5VLtgnTXdgnUs71f7LuCWhAkWk=";
> +    hash = "sha256-vCvJF2kcFTfVubyhRoQ3F2gJx+EeVpTKeanKEjRdy54=";
>    };
>  
>    nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
