From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 22:19:55 +0000
Message-ID: <574002.rc4304749120@nixpkgs.nixlore.dev>
In-Reply-To: <574002.rc4303919191@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.rc4303919191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4304749120
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
> @@ -9,13 +9,17 @@
>    gnumake,
>    gnused,
>    iconv,
> +  libplist,

I wish ⌘⌥O (to trigger “organize imports”) would clean these up for you with the Nix IntelliJ plugin.
