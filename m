From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nsapi: 3.1.2 -> 3.1.3
Date: Sat, 01 Nov 2025 03:28:39 +0000
Message-ID: <457416.rc2483079932@nixpkgs.nixlore.dev>
In-Reply-To: <457416.patch.c52c8f284c63@nixpkgs.nixlore.dev>
References: <457416@nixpkgs.nixlore.dev> <457416.patch.c52c8f284c63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457416#discussion_r2483079932
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nsapi/default.nix b/pkgs/development/python-modules/nsapi/default.nix
> @@ -18,7 +18,7 @@ buildPythonPackage rec {
>      owner = "aquatix";
>      repo = "ns-api";
>      tag = "v${version}";
> -    sha256 = "sha256-H8qxqzcGZ52W/HbTuKdnfnaYdZFaxzuUhrniS1zsL2w=";
> +    sha256 = "sha256-Buhc0643WeX/4ZU/RkzNWiFjfEAJUtNL6uJ98unTnCg=";

```suggestion
    hash = "sha256-Buhc0643WeX/4ZU/RkzNWiFjfEAJUtNL6uJ98unTnCg=";
```
