From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gnome2: drop package set
Date: Tue, 04 Aug 2026 17:00:24 +0000
Message-ID: <544888.rc3714577039@nixpkgs.nixlore.dev>
In-Reply-To: <544888.patch.7796168a3c61@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev> <544888.patch.7796168a3c61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888#discussion_r3714577039
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtkglext/package.nix b/pkgs/by-name/gt/gtkglext/package.nix
> @@ -32,6 +32,9 @@ stdenv.mkDerivation {
>      sha256 = "1d1bp4635nla7d07ci40c7w4drkagdqk8wg93hywvdipmjfb4yqb";
>    };
>  
> +  strictDeps = true;

This package can be dropped, it's archived (unmaintained):
https://gitlab.gnome.org/Archive/gtkglext

Last update was 2014

If you don't want to yet (too many dependants?) I can do it in a follow-up PR (plan to remove all archived GNOME packages).
