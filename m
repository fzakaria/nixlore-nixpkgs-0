From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: update dependencies
Date: Thu, 23 Jul 2026 12:13:58 +0000
Message-ID: <543477.rc3637978660@nixpkgs.nixlore.dev>
In-Reply-To: <543477.patch.7d349cf5dbd8@nixpkgs.nixlore.dev>
References: <543477@nixpkgs.nixlore.dev> <543477.patch.7d349cf5dbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543477#discussion_r3637978660
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -16,94 +15,201 @@
> [...]
> -  # Plugins
> +  # Plugins (all are enabled by default)
>    withColorer ? true,
>    spdlog,
>    libxml2,
>    withMultiArc ? true,
>    libarchive,
> -  pcre,

i wonder whether it makes sense to split the pcre removal here into its own PR. The plugin thing looks quite complicated and probably needs more review than just a simple removal of an unused pcre dependency.
