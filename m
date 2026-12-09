From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hockeypuck-web: move to hockeypuck.passthru.web
Date: Wed, 09 Dec 2026 08:54:19 +0000
Message-ID: <589585.rc4853900362@nixpkgs.nixlore.dev>
In-Reply-To: <589585.rc4852561961@nixpkgs.nixlore.dev>
References: <589585@nixpkgs.nixlore.dev> <589585.rc4852561961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589585#discussion_r4853900362
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1251,6 +1251,7 @@ mapAliases {
>    hiPrio = warnAlias "'hiPrio' has been removed from pkgs, use `lib.hiPrio` instead" lib.hiPrio; # Added 2025-10-30
>    hiraeth = throw "hiraeth has been removed due to being unmaintained upstream";
>    hobbes = throw "hobbes has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-20
> +  hockeypuck-web = warnAlias "'hockeypuck-web' has been renamed to 'hockeypuck.web'"; # Added 2026-11-27

Oops my bad, thanks for catching this, I opened https://github.com/NixOS/nixpkgs/pull/599749
