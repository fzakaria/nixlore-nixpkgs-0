From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pond: init at 0-unstable-2025-01-03
Date: Tue, 15 Sep 2026 19:13:33 +0000
Message-ID: <560094.rc4019304597@nixpkgs.nixlore.dev>
In-Reply-To: <560094.patch.1a4054474321@nixpkgs.nixlore.dev>
References: <560094@nixpkgs.nixlore.dev> <560094.patch.1a4054474321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560094#discussion_r4019304597
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pond/package.nix b/pkgs/by-name/po/pond/package.nix

```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```
It seems `pond` is also supported on Darwin, so I'd suggest extending meta.platforms. I can help test if you decide to do so. Other than that, LGTM!
