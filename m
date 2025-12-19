From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wechat: incorrect hash
Date: Fri, 19 Dec 2025 15:26:07 +0000
Message-ID: <472412.c3675490355@nixpkgs.nixlore.dev>
In-Reply-To: <472412@nixpkgs.nixlore.dev>
References: <472412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472412#issuecomment-3675490355
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducible locally.

For samples of good files, download directly from https://linux.weixin.qq.com/.
For samples of bad files:
- `WeChatLinux_x86_64.AppImage`: https://upload.disroot.org/r/b4Bu85u4#8OAtie1I9z9IFoY5Ftp2J9nvKPoQMvLjuHLt2SD6EnY=
- `WeChatLinux_arm64.AppImage`: https://upload.disroot.org/r/F72usjCN#egt+rgMrEmc1feCJ/SvZTsr6zD7y5IC+I9k9gbuagdY=

```
$ nix hash file bad/WeChatLinux_arm64.AppImage
sha256-qkNLA8nILsIi2ciIzr9pb3PejhbEvZ5fe4GlmjyjrEI=
$ nix hash file bad/WeChatLinux_x86_64.AppImage
sha256-d/zdb69gmIcgAFCbWLKGfmD8ZFfuDlYdOy7vUJ7SiXc=

$ nix hash file good/WeChatLinux_arm64.AppImage 
sha256-/d5crM6IGd0k0fSlBSQx4TpIVX/8iib+an0VMkWMNdw=
$ nix hash file good/WeChatLinux_x86_64.AppImage 
sha256-+r5Ebu40GVGG2m2lmCFQ/JkiDsN/u7XEtnLrB98602w=
```
