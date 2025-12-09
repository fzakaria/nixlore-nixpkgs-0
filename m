From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wechat: incorrect source hash
Date: Tue, 09 Dec 2025 09:33:04 +0000
Message-ID: <469208.c3631237216@nixpkgs.nixlore.dev>
In-Reply-To: <469208@nixpkgs.nixlore.dev>
References: <469208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469208#issuecomment-3631237216
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% nix-prefetch-url https://web.archive.org/web/20251106024910/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.AppImage
path is '/nix/store/7833845hlhpsn1q1fpp53j8lhcd41vk7-WeChatLinux_arm64.AppImage'
1p1mii2k45bxdbz2d2pwgxalhfp164j0b9gls4jds6c8rsn5rppx

% nix hash convert --hash-algo sha256 --from nix32 1p1mii2k45bxdbz2d2pwgxalhfp164j0b9gls4jds6c8rsn5rppx
sha256-/d5crM6IGd0k0fSlBSQx4TpIVX/8iib+an0VMkWMNdw=

% eza -lB /nix/store/7833845hlhpsn1q1fpp53j8lhcd41vk7-WeChatLinux_arm64.AppImage
.r--r--r--@ 270,838,280 root  1 Jan  1970 /nix/store/7833845hlhpsn1q1fpp53j8lhcd41vk7-WeChatLinux_arm64.AppImage
```
Can you check what was downloaded?
