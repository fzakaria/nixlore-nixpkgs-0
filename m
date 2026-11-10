From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-luminous: 0.1.21 -> 0.1.22
Date: Tue, 10 Nov 2026 02:48:27 +0000
Message-ID: <584972.c6757551386@nixpkgs.nixlore.dev>
In-Reply-To: <584972@nixpkgs.nixlore.dev>
References: <584972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584972#issuecomment-6757551386
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we are already not wrapping with slurp, they did remove glib from here, strange: https://github.com/waycrate/xdg-desktop-portal-luminous/compare/v0.1.21...v0.1.22#diff-b335630551682c19a781afebcf4d07bf978fb1f8ac04c6bf87428ed5106870f5

> glib needed. Finding slurp.
> 
> ```
>  0x0000000000000001 (NEEDED)             Shared library: [libglib-2.0.so.0]
> ```
