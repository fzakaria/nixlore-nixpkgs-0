From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxext-rediraffe: fix build
Date: Sat, 21 Mar 2026 23:30:36 +0000
Message-ID: <501461.rc2970526462@nixpkgs.nixlore.dev>
In-Reply-To: <501461.patch.29705b6cf653@nixpkgs.nixlore.dev>
References: <501461@nixpkgs.nixlore.dev> <501461.patch.29705b6cf653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501461#discussion_r2970526462
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxext-rediraffe/default.nix b/pkgs/development/python-modules/sphinxext-rediraffe/default.nix
> @@ -20,13 +20,9 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      # Fixes "packaging.version.InvalidVersion: Invalid version: 'main'"

```suggestion
```
