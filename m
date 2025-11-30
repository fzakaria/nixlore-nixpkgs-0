From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.certifi: 2025.07.14 -> 2025.11.12
Date: Sun, 30 Nov 2025 02:38:01 +0000
Message-ID: <466085.rc2573306084@nixpkgs.nixlore.dev>
In-Reply-To: <466085.patch.a7826ed01b58@nixpkgs.nixlore.dev>
References: <466085@nixpkgs.nixlore.dev> <466085.patch.a7826ed01b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466085#discussion_r2573306084
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certifi/default.nix b/pkgs/development/python-modules/certifi/default.nix
> @@ -19,7 +19,7 @@ buildPythonPackage rec {
>      owner = "certifi";
>      repo = "python-certifi";
>      rev = version;

```suggestion
    tag = version;
```
