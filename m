From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-notes: move some things from the nixpkgs changelog to here
Date: Sun, 10 Aug 2025 11:54:57 +0000
Message-ID: <432348.rc2265249425@nixpkgs.nixlore.dev>
In-Reply-To: <432348.patch.8c1d1b0249b8@nixpkgs.nixlore.dev>
References: <432348@nixpkgs.nixlore.dev> <432348.patch.8c1d1b0249b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432348#discussion_r2265249425
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -63,12 +61,6 @@
> [...]
>    Changelog: https://github.com/podofo/podofo/blob/1.0.0/CHANGELOG.md, API-Migration-Guide: https://github.com/podofo/podofo/blob/1.0.0/API-MIGRATION.md.
>  
> -- NetBox was updated to `>= 4.3.0`. Have a look at the breaking changes
> -  of the [4.3 release](https://github.com/netbox-community/netbox/releases/tag/v4.2.0),
> -  make the required changes to your database, if needed, then upgrade by setting `services.netbox.package = pkgs.netbox_4_3;` in your configuration.
> -
> -- `privatebin` has been updated to `2.0.0`. This release changes configuration defaults including switching the template and removing legacy features. See the [v2.0.0 changelog entry](https://github.com/PrivateBin/PrivateBin/releases/tag/2.0.0) for details on how to upgrade.
> -

Same here, doesn't seem NixOS specific.
