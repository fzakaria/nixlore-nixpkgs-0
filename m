From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: refactor to allow darwin builds
Date: Fri, 10 Apr 2026 16:28:36 +0000
Message-ID: <505658.rc3065525080@nixpkgs.nixlore.dev>
In-Reply-To: <505658.rc3065474659@nixpkgs.nixlore.dev>
References: <505658@nixpkgs.nixlore.dev> <505658.rc3065474659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505658#discussion_r3065525080
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zinit/package.nix b/pkgs/by-name/zi/zinit/package.nix
> @@ -41,6 +45,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      mkdir -p ${placeholder "man"}/share/man/man{1..9}

Please see [this](https://github.com/NixOS/nixpkgs/pull/358234#discussion_r1874772231)

https://github.com/zdharma-continuum/zinit/blob/6c9ac1c4bc9bcaede64cb473759ac2c5b9187f98/zinit.zsh#L1331-L1334

Or we can patch that behaviour, but this is enough.
