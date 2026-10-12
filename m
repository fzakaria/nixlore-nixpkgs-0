From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: make compound licenses the default
Date: Mon, 12 Oct 2026 13:12:15 +0000
Message-ID: <568049.rc4248398651@nixpkgs.nixlore.dev>
In-Reply-To: <568049.rc4246027012@nixpkgs.nixlore.dev>
References: <568049@nixpkgs.nixlore.dev> <568049.rc4246027012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568049#discussion_r4248398651
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -222,23 +222,57 @@ If this list is not empty, the package is marked as "insecure", meaning that it
>  
>  The `meta.license` attribute should preferably contain a value from `lib.licenses` defined in [`nixpkgs/lib/licenses/licenses.nix`](https://github.com/NixOS/nixpkgs/blob/master/lib/licenses/licenses.nix), or in-place license description of the same format if the license is unlikely to be useful in another expression.
>  
> +### Multiple Licenses {#sec-meta-license-multiple}
> +
> +If the package includes files which are individually subject to multiple licenses, the following license operators should be used. These produce compound licenses, and model the structure of SPDX license expressions.

The stdenv/meta.chapter.md file definitely doesn't follow that rule -- should I fix the whole file?
