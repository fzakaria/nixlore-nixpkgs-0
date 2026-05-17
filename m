From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mirakuru: increase darwin test timeout
Date: Sun, 17 May 2026 19:16:00 +0000
Message-ID: <514828.rc3255335985@nixpkgs.nixlore.dev>
In-Reply-To: <514828.patch.b30f3da85530@nixpkgs.nixlore.dev>
References: <514828@nixpkgs.nixlore.dev> <514828.patch.b30f3da85530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514828#discussion_r3255335985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mirakuru/default.nix b/pkgs/development/python-modules/mirakuru/default.nix
> @@ -25,6 +25,11 @@ buildPythonPackage rec {
>      hash = "sha256-3WyjvHxr+6kG+cLSCEZkHoA70mSoT66ubmp0W9g2yJM=";
>    };
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''

```suggestion
  postPatch = ''
```
A person updating on linux should not break this.
