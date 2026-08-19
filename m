From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Wed, 19 Aug 2026 22:58:16 +0000
Message-ID: <530025.rc3817355718@nixpkgs.nixlore.dev>
In-Reply-To: <530025.rc3812689526@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev> <530025.rc3812689526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#discussion_r3817355718
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -149,6 +149,10 @@
>  
>  - The deprecated `appimageTools.extractType1`, `appimageTools.extractType2`, and `appimageTools.wrapType1` aliases now emit warnings. Use `appimageTools.extract` and `appimageTools.wrapType2` instead.
>  
> +- NetBox was updated to `>= 4.6.7`. Have a look at the breaking changes
> +  of the [4.6 release](https://github.com/netbox-community/netbox/releases/tag/v4.6.0),
> +  make the required changes to your database, if needed, then upgrade by setting `services.netbox.package = pkgs.netbox_4_6;` in your configuration.
> +

Fixed.
