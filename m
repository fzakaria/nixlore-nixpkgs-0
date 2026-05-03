From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] various: move netbox plugins to package set
Date: Sun, 03 May 2026 18:29:58 +0000
Message-ID: <515498.rc3178568392@nixpkgs.nixlore.dev>
In-Reply-To: <515498.patch.b6d8e841f9e7@nixpkgs.nixlore.dev>
References: <515498@nixpkgs.nixlore.dev> <515498.patch.b6d8e841f9e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515498#discussion_r3178568392
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2883,6 +2883,8 @@ with pkgs;
>    # Not in aliases because it wouldn't get picked up by callPackage
>    netbox = netbox_4_5;
>  
> +  netboxPlugins = recurseIntoAttrs netbox_4_5.plugins;

```suggestion
  netboxPlugins = recurseIntoAttrs netbox.plugins;
```
