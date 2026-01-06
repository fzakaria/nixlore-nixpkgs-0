From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: add static packages
Date: Tue, 06 Jan 2026 15:38:26 +0000
Message-ID: <459002.rc2665345776@nixpkgs.nixlore.dev>
In-Reply-To: <459002.patch.d5454dc3f2b0@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev> <459002.patch.d5454dc3f2b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002#discussion_r2665345776
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix
> @@ -2,51 +2,62 @@
> [...]
> -  # features, and being up-to-date, are very loose.
> -  #
> -  # Rebuilding the Linux headers from source correctly is something we can defer
> -  # till we have access to gcc/binutils/perl. For now we can use Guix's assembled
> -  # kernel header distribution and assume it's good enough.
>    pname = "linux-headers";
> -  version = "4.14.67";
> +  version = "6.5.6";

Curious: why this version specifically?
