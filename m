From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python3-otr: fix build, modernize
Date: Mon, 27 Jul 2026 04:59:11 +0000
Message-ID: <546133.rc3654506799@nixpkgs.nixlore.dev>
In-Reply-To: <546133.patch.383949df6458@nixpkgs.nixlore.dev>
References: <546133@nixpkgs.nixlore.dev> <546133.patch.383949df6458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546133#discussion_r3654506799
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -426,11 +426,11 @@ mapAliases {
>    orange-widgets-base = throw "'orange-widgets-base' has been removed as it was unmaintained and depended on qt5 webengine"; # Added 2026-02-10
>    orderedset = throw "orderedset has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
>    orm = throw "orm has been removed as it is unmaintained"; # added 2025-08-27
> +  otr = warnAlias "otr has been renamed to python3-otr" python3-otr;

I'm not sure the reason but the `added <date>` comment is usually required.
