From: "rafalb8" <rafalb8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware regression: MediaTek mt7921e WiFi broken
Date: Fri, 17 Oct 2025 12:19:59 +0000
Message-ID: <444538.c3415334416@nixpkgs.nixlore.dev>
In-Reply-To: <444538@nixpkgs.nixlore.dev>
References: <444538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444538#issuecomment-3415334416
X-GitHub-Login: rafalb8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a workaround: https://github.com/NixOS/nixpkgs/issues/448088#issuecomment-3366937219
> Booting with `mt7921_common.disable_clc=1` should be an OK workaround for now.
