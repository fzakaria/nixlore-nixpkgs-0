From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: fix homepages [9/10]
Date: Fri, 02 Oct 2026 21:53:28 +0000
Message-ID: <567137.rc4170143372@nixpkgs.nixlore.dev>
In-Reply-To: <567137.patch.18417762844f@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev> <567137.patch.18417762844f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137#discussion_r4170143372
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omegat/package.nix b/pkgs/by-name/om/omegat/package.nix
> @@ -44,7 +44,7 @@ stdenv.mkDerivation {
>        tool with fuzzy matching, translation memory, keyword search, glossaries, and
>        translation leveraging into updated projects.
>      '';
> -    homepage = "http://www.omegat.org/";
> +    homepage = "https://sourceforge.net/projects/omegat/";

this one seems to work, but could be made into https
