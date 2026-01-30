From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.kfactory: 2.0.0 -> 2.3.0
Date: Fri, 30 Jan 2026 22:42:30 +0000
Message-ID: <485375.rc2748268512@nixpkgs.nixlore.dev>
In-Reply-To: <485375.patch.84d42c6d5edd@nixpkgs.nixlore.dev>
References: <485375@nixpkgs.nixlore.dev> <485375.patch.84d42c6d5edd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485375#discussion_r2748268512
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kfactory/default.nix b/pkgs/development/python-modules/kfactory/default.nix
> @@ -32,7 +32,7 @@
>  
>  buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```
Consider switching to the `finalAttrs` pattern in the meantime.
