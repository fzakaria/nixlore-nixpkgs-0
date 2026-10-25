From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic-monty: fix system libs
Date: Sun, 25 Oct 2026 16:52:56 +0000
Message-ID: <578843.rc4371591562@nixpkgs.nixlore.dev>
In-Reply-To: <578843.patch.25de9d7148af@nixpkgs.nixlore.dev>
References: <578843@nixpkgs.nixlore.dev> <578843.patch.25de9d7148af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578843#discussion_r4371591562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-monty/default.nix b/pkgs/development/python-modules/pydantic-monty/default.nix
> @@ -2,6 +2,8 @@
>    lib,
>    buildPythonPackage,
>    fetchFromGitHub,
> +  pkgs,

```suggestion
  zsdt,
```
and inherit it in python-packages.nix
