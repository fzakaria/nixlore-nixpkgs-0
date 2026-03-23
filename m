From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyscf: fix numpy/scipy scalar conversion issues
Date: Mon, 23 Mar 2026 11:45:24 +0000
Message-ID: <502520.rc2974529887@nixpkgs.nixlore.dev>
In-Reply-To: <502520.patch.890c689ae68e@nixpkgs.nixlore.dev>
References: <502520@nixpkgs.nixlore.dev> <502520.patch.890c689ae68e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502520#discussion_r2974529887
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -2,6 +2,7 @@
>    buildPythonPackage,
>    lib,
>    fetchFromGitHub,
> +  fetchpatch,

```suggestion
```
Left over from an attempt to patch first?
