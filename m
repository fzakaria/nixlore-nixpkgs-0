From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.saxonche: 12.9.0 -> 13.1.0
Date: Fri, 12 Jun 2026 18:43:54 +0000
Message-ID: <530779.rc3405538031@nixpkgs.nixlore.dev>
In-Reply-To: <530779.patch.32be25861ab1@nixpkgs.nixlore.dev>
References: <530779@nixpkgs.nixlore.dev> <530779.patch.32be25861ab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530779#discussion_r3405538031
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/saxonche/default.nix b/pkgs/development/python-modules/saxonche/default.nix
> @@ -7,8 +7,11 @@
>    stdenv,
>    zlib,
>  }:
> +assert python.implementation == "cpython";

should this maybe go in `disabled` instead?
