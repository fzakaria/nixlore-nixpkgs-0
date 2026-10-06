From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyluwen: fix segfault
Date: Tue, 06 Oct 2026 18:06:51 +0000
Message-ID: <570954.rc4198827117@nixpkgs.nixlore.dev>
In-Reply-To: <570954.patch.c14861fecc61@nixpkgs.nixlore.dev>
References: <570954@nixpkgs.nixlore.dev> <570954.patch.c14861fecc61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570954#discussion_r4198827117
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyluwen/default.nix b/pkgs/development/python-modules/pyluwen/default.nix
> @@ -13,6 +14,8 @@ buildPythonPackage (finalAttrs: {
>    pyproject = true;
>    __structuredAttrs = true;
>  
> +  disabled = pythonOlder "3.11";

```suggestion
```
No need to bother explicitly disabling it for 3.11. We stopped doing that.
