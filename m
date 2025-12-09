From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wechat: incorrect source hash
Date: Tue, 09 Dec 2025 10:03:14 +0000
Message-ID: <469208.c3631369857@nixpkgs.nixlore.dev>
In-Reply-To: <469208@nixpkgs.nixlore.dev>
References: <469208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469208#issuecomment-3631369857
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alemonmk I don't have `nix hash coonvert` subcommand:

```
❯ nix-prefetch-url https://web.archive.org/web/20251106024910/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.AppImage
path is '/nix/store/7833845hlhpsn1q1fpp53j8lhcd41vk7-WeChatLinux_arm64.AppImage'
1p1mii2k45bxdbz2d2pwgxalhfp164j0b9gls4jds6c8rsn5rppx

↕️  1 ~/Downloads via  took 54s 
❯ nix hash convert --hash-algo sha256 --from nix32 1p1mii2k45bxdbz2d2pwgxalhfp164j0b9gls4jds6c8rsn5rppx
error: 'convert' is not a recognised command
Try 'nix --help' for more information.
```

I use Lix 2.93.3 but it is not mentioned in the regular Nix's man as well.
