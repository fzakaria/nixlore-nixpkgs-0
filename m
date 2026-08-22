From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-*: remove (moved to netboxPlugins package set)
Date: Sat, 22 Aug 2026 21:24:51 +0000
Message-ID: <531181.rc3837048216@nixpkgs.nixlore.dev>
In-Reply-To: <531181.patch.8958184c2fde@nixpkgs.nixlore.dev>
References: <531181@nixpkgs.nixlore.dev> <531181.patch.8958184c2fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531181#discussion_r3837048216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -421,6 +421,20 @@ mapAliases {
>    myst-docutils = warnAlias "'myst-docutils' has been removed as it was identical to 'myst-parser'" myst-parser;
>    napari-npe2 = warnAlias "napari-npe2 has been renamed to 'npe2'" npe2; # added 2026-07-28
>    net2grid = throw "'net2grid' has been renamed to/replaced by 'gridnet'"; # Converted to throw 2025-10-29
> +  netbox-attachments = throw "'netbox-attachments' has been moved to package set by 'netboxPlugins'"; # Added 2026-06-13

```suggestion
  netbox-attachments = throw "'netbox-attachments' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
```
and all the others, otherwise LGTM
