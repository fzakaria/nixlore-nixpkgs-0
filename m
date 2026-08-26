From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-*: remove (moved to netboxPlugins package set)
Date: Wed, 26 Aug 2026 12:55:46 +0000
Message-ID: <531181.rc3862913458@nixpkgs.nixlore.dev>
In-Reply-To: <531181.patch.8958184c2fde@nixpkgs.nixlore.dev>
References: <531181@nixpkgs.nixlore.dev> <531181.patch.8958184c2fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531181#discussion_r3862913458
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-config-backup/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-config-backup/package.nix
> @@ -5,9 +5,12 @@
>    setuptools,
>    netbox,
>    python,
> -  netbox-napalm-plugin,
> +  netboxPlugins

Typo:

```suggestion
  netboxPlugins,
```
