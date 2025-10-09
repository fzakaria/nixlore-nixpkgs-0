From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netbox_4_4: init at 4.4.2
Date: Thu, 09 Oct 2025 11:29:21 +0000
Message-ID: <440403.rc2416471994@nixpkgs.nixlore.dev>
In-Reply-To: <440403.patch.5518f1e35f24@nixpkgs.nixlore.dev>
References: <440403@nixpkgs.nixlore.dev> <440403.patch.5518f1e35f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440403#discussion_r2416471994
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -187,9 +183,10 @@
> [...]
>  
> -- NetBox was updated to `>= 4.3.0`. Have a look at the breaking changes
> -  of the [4.3 release](https://github.com/netbox-community/netbox/releases/tag/v4.2.0),
> -  make the required changes to your database, if needed, then upgrade by setting `services.netbox.package = pkgs.netbox_4_3;` in your configuration.
> +- NetBox was updated to `>= 4.4.0`. Have a look at the breaking changes
> +  of the [4.3 release](https://github.com/netbox-community/netbox/releases/tag/v4.3.0)
> +  and the [4.4 release](https://github.com/netbox-community/netbox/releases/tag/v4.4.0),
> +  make the required changes to your database, if needed, then upgrade by setting `services.netbox.package = pkgs.netbox_4_;` in your configuration.

Small typo:

```suggestion
  make the required changes to your database, if needed, then upgrade by setting `services.netbox.package = pkgs.netbox_4_4;` in your configuration.
```
