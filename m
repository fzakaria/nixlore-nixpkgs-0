From: "Dragon1573" <Dragon1573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: stop adding `x-scheme-handler/clash{,-verge}=clash-verge.desktop` to `~/.config/mimeapps.list` while launching
Date: Thu, 16 Jul 2026 02:22:51 +0000
Message-ID: <539637.c4987518530@nixpkgs.nixlore.dev>
In-Reply-To: <539637@nixpkgs.nixlore.dev>
References: <539637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539637#issuecomment-4987518530
X-GitHub-Login: Dragon1573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!IMPORTANT]
> 
> This is one of the clash-verge-rev maintainers speaking.
> 
> _Clash Verge Rev_ **ONLY** officially provides Debian-series `*.deb` and Fedora-series `*.rpm` for Linux, `*.dmg` for macOS and `.exe` for Windows. The **ONLY** officially published package manager is WinGet[^1][^2]. We **DOES NOT** provide any extra release format or holding any other release channel for Linux distribution. For Debian/Ubuntu/Fedora/RHEL/CentOS users, they can't directly install our package just with one-shot[^3] `apt install` or `yum install`. We didn't publish them into the package index. 

[^1]: See [WinGet Manifests](https://github.com/microsoft/winget-pkgs/tree/master/manifests/c/ClashVergeRev/ClashVergeRev)
[^2]: See [automation pipeline](https://github.com/clash-verge-rev/clash-verge-rev/blob/dev/.github/workflows/release.yml#L599-L621)
[^3]: You can't just `apt install clash-verge-rev` or `yum install clash-verge-rev` as they aren't stored in online index. You **HAVE TO** download our assets and run `apt install ./Clash.Verge_2.5.1_amd64.deb`.
