From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Mon, 20 Jul 2026 16:42:09 +0000
Message-ID: <509697.rc3615931987@nixpkgs.nixlore.dev>
In-Reply-To: <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev> <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#discussion_r3615931987
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
> @@ -5,8 +5,20 @@
>    hostPlatform,
>    fetchurl,
>    checkMeta,
> +  devShell,

This seems to be a function
```suggestion
  mkDevShell,
```
