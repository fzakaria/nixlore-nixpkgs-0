From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxfont_2: 2.0.8 -> 2.0.9
Date: Thu, 06 Aug 2026 11:34:01 +0000
Message-ID: <549848.c5204107160@nixpkgs.nixlore.dev>
In-Reply-To: <549848@nixpkgs.nixlore.dev>
References: <549848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549848#issuecomment-5204107160
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the changed upstream default, this PR also disables fontserver support.
> Fontservers have been deprecated for many years and the vast majority of users will not notice this changed default (Debian has built with --disable-fc for years).

I suppose that in the 26.05 backport we might better keep it by explicitly passing `--enable-fc`.
