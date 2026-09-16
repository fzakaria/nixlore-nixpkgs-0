From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 1.2.10 -> 1.2.15
Date: Wed, 16 Sep 2026 13:24:15 +0000
Message-ID: <563745.rc4026529977@nixpkgs.nixlore.dev>
In-Reply-To: <563745.patch.adca85f72396@nixpkgs.nixlore.dev>
References: <563745@nixpkgs.nixlore.dev> <563745.patch.adca85f72396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563745#discussion_r4026529977
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dulwich/default.nix b/pkgs/development/python-modules/dulwich/default.nix
> @@ -25,19 +25,19 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "dulwich";
> -  version = "1.2.10";
> +  version = "1.2.15";
>    pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
If you don't mind.
