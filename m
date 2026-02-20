From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mozillavpn:_2.32.0_=E2=86=92_2.33.1?=
Date: Fri, 20 Feb 2026 03:10:32 +0000
Message-ID: <488877.rc2831142089@nixpkgs.nixlore.dev>
In-Reply-To: <488877.rc2830744557@nixpkgs.nixlore.dev>
References: <488877@nixpkgs.nixlore.dev> <488877.rc2830744557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488877#discussion_r2831142089
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozillavpn/package.nix b/pkgs/by-name/mo/mozillavpn/package.nix
> @@ -23,20 +24,15 @@
> [...]
>    };
>    patches = [
> -    # VPN-7309: Qt 6.10 QML loading fixes (#10832)
> -    (fetchpatch {
> -      url = "https://github.com/mozilla-mobile/mozilla-vpn-client/commit/5e7a26efd5acc3cdeeda8d1954459bff1a7e373e.patch";
> -      hash = "sha256-CdvEuASPNYzQwyCMKXWZObOHH55WRFsxGYlEP8b20Mc=";
> -    })
>    ];

This `patches` variable is `inherit`ed in multiple places, so I prefer to leave it present and empty, as [previously discussed](https://github.com/NixOS/nixpkgs/pull/378130#discussion_r1936368780).
