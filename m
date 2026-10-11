From: "legacynode" <legacynode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperhdr: 21.0.0.0 -> 22.0.0.0
Date: Sun, 11 Oct 2026 08:41:49 +0000
Message-ID: <572369.rc4240917907@nixpkgs.nixlore.dev>
In-Reply-To: <572369.rc4238659139@nixpkgs.nixlore.dev>
References: <572369@nixpkgs.nixlore.dev> <572369.rc4238659139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572369#discussion_r4240917907
X-GitHub-Login: legacynode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
> @@ -22,35 +24,36 @@
> [...]
>      pkg-config
>      qt6Packages.wrapQtAppsHook
>    ];
>  
> -  patches = [
> -    # Allow completely unvendoring hyperhdr
> -    # This can be removed on the next hyperhdr release
> -    ./unvendor.patch

Done.
