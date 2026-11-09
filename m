From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.rmlint: fix build
Date: Mon, 09 Nov 2026 19:41:03 +0000
Message-ID: <577125.rc4517145885@nixpkgs.nixlore.dev>
In-Reply-To: <577125.patch.4ba60e990ce2@nixpkgs.nixlore.dev>
References: <577125@nixpkgs.nixlore.dev> <577125.patch.4ba60e990ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577125#discussion_r4517145885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
> @@ -14,6 +14,7 @@
>    pkg-config,
>    polkit,
>    python3,

```suggestion
```
otherwise overrides can very easily go wrong, so also python3Packages.pygobject3 and python3Packages.python
