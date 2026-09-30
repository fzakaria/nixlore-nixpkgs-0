From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pynitrokey: fix PIV applet
Date: Wed, 30 Sep 2026 11:07:44 +0000
Message-ID: <568555.rc4143884449@nixpkgs.nixlore.dev>
In-Reply-To: <568555@nixpkgs.nixlore.dev>
References: <568555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568555#discussion_r4143884449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynitrokey/default.nix b/pkgs/development/python-modules/pynitrokey/default.nix
> @@ -59,12 +60,6 @@ buildPythonPackage {
>      nethsm
>    ];
>  
> -  optional-dependencies = {

This is correct https://github.com/Nitrokey/pynitrokey/blob/main/pyproject.toml#L44
