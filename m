From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deltachat2: 0.9.0 -> 0.10.0
Date: Wed, 15 Apr 2026 15:40:48 +0000
Message-ID: <510102.rc3087657292@nixpkgs.nixlore.dev>
In-Reply-To: <510102.patch.2134dd24de15@nixpkgs.nixlore.dev>
References: <510102@nixpkgs.nixlore.dev> <510102.patch.2134dd24de15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510102#discussion_r3087657292
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deltachat2/default.nix b/pkgs/development/python-modules/deltachat2/default.nix
> @@ -9,14 +9,14 @@
>  
>  buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```
same nit :)
