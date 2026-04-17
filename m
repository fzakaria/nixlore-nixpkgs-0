From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bidsschematools: 1.2.1 -> 1.2.2
Date: Fri, 17 Apr 2026 16:06:57 +0000
Message-ID: <510705.rc3101661991@nixpkgs.nixlore.dev>
In-Reply-To: <510705.patch.20e14a9e4219@nixpkgs.nixlore.dev>
References: <510705@nixpkgs.nixlore.dev> <510705.patch.20e14a9e4219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510705#discussion_r3101661991
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bidsschematools/default.nix b/pkgs/development/python-modules/bidsschematools/default.nix
> @@ -10,14 +10,14 @@
>  
>  buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: { ...
```
nit, feel free to ignore :)
