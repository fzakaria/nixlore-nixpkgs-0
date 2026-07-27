From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grayjay: unvendor and aarch64 support; curl-impersonate[Full]: add support for optional features/init
Date: Mon, 27 Jul 2026 04:14:07 +0000
Message-ID: <545422.rc3654353395@nixpkgs.nixlore.dev>
In-Reply-To: <545422.rc3653631321@nixpkgs.nixlore.dev>
References: <545422@nixpkgs.nixlore.dev> <545422.rc3653631321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545422#discussion_r3654353395
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curl-impersonate/package.nix b/pkgs/by-name/cu/curl-impersonate/package.nix

It's not done that way in normal curl; I modeled this after the normal curl/curlFull split

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/cu/curlMinimal/package.nix#L13-L14

Also, given that curl-impersonate is meant to mimic specific browser behaviour, there's a nonzero chance that enabling this could break things that depended on it being disabled.
