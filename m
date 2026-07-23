From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: update dependencies
Date: Thu, 23 Jul 2026 20:38:58 +0000
Message-ID: <543477.rc3641235411@nixpkgs.nixlore.dev>
In-Reply-To: <543477.rc3637978660@nixpkgs.nixlore.dev>
References: <543477@nixpkgs.nixlore.dev> <543477.rc3637978660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543477#discussion_r3641235411
X-GitHub-Login: SeTSeR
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

Also probably we should replace maintainer in issue now.
