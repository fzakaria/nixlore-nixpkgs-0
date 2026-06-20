From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: add libXcursor and libXi to buildInputs
Date: Sat, 20 Jun 2026 08:43:34 +0000
Message-ID: <533513.c4757038052@nixpkgs.nixlore.dev>
In-Reply-To: <533513@nixpkgs.nixlore.dev>
References: <533513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533513#issuecomment-4757038052
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems odd. niri doesn't link to either `libXcursor` or `libXi` on my system and works without issues. the [arch package](https://gitlab.archlinux.org/archlinux/packaging/packages/niri/-/blob/main/PKGBUILD) also doesn't seem to pull those in, so i would think the underlying issue is a different one.

Could you provide the crash-log and ideally a relevant part of your config to make this reproducible?
