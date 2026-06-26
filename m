From: "freyacodes" <freyacodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 5.4.1 -> 5.6.0
Date: Fri, 26 Jun 2026 12:46:31 +0000
Message-ID: <534312.rc3481456772@nixpkgs.nixlore.dev>
In-Reply-To: <534312.patch.b8ada0d7b05d@nixpkgs.nixlore.dev>
References: <534312@nixpkgs.nixlore.dev> <534312.patch.b8ada0d7b05d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534312#discussion_r3481456772
X-GitHub-Login: freyacodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenv,
>    fetchurl,
> +  withAi ? false,

I'm wondering whether this would be nicer as `useAi` to match the upstream. Either way is probably fine
