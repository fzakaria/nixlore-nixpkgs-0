From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wechat: 4.1.4.12-31227 -> 4.1.4.15-31252 for darwin, 4.1.0.10 -> 4.1.0.13 for {aarch64,x86_64}-linux
Date: Mon, 08 Dec 2025 06:41:14 +0000
Message-ID: <459012.c3625262661@nixpkgs.nixlore.dev>
In-Reply-To: <459012@nixpkgs.nixlore.dev>
References: <459012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459012#issuecomment-3625262661
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aarch64 hash seems to be wrong?
```
error: hash mismatch in fixed-output derivation '/nix/store/fz13abf1y3dmgdd7rxs7lazay6cczxdf-WeChatLinux_arm64.AppImage.drv':
        likely URL: https://web.archive.org/web/20251106024910/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.AppImage
         specified: sha256-/d5crM6IGd0k0fSlBSQx4TpIVX/8iib+an0VMkWMNdw=
            got:    sha256-qkNLA8nILsIi2ciIzr9pb3PejhbEvZ5fe4GlmjyjrEI=
```
