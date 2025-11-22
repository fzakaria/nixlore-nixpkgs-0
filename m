From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: support building with ffmpeg 8
Date: Sat, 22 Nov 2025 08:13:41 +0000
Message-ID: <456828.c3566045924@nixpkgs.nixlore.dev>
In-Reply-To: <456828@nixpkgs.nixlore.dev>
References: <456828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456828#issuecomment-3566045924
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sigh, this broke `mlt` build ([log here](https://hydra.nixos.org/build/314113340/nixlog/1/tail)).  Lack of trying out?  Anyway, mlt blocks some popular apps (krita, kdenlive).

Support for ffmpeg is reportedly added in [mlt 7.34.0](https://www.mltframework.org/blog/v7.34.0_released/), but I'm not sure about keeping to roll more and more updates when we're about to release stable within days.

/cc the corresponding staging-next PR https://github.com/NixOS/nixpkgs/pull/461523
