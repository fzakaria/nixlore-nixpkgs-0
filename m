From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_18.bcachefs
Date: Thu, 03 Dec 2026 07:27:12 +0000
Message-ID: <591440.c7371014258@nixpkgs.nixlore.dev>
In-Reply-To: <591440@nixpkgs.nixlore.dev>
References: <591440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591440#issuecomment-7371014258
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't occur on bcachefs kernel module, closing.
```
[nix-shell:~]$ tree /nix/store/qv94ynsal03flmjvl8fmbr2m43yk2sq1-bcachefs-7.3.7-1.39.7
/nix/store/qv94ynsal03flmjvl8fmbr2m43yk2sq1-bcachefs-7.3.7-1.39.7
└── lib
    └── modules
        └── 7.3.7
            └── updates
                └── src
                    └── fs
                        └── bcachefs
                            ├── bcachefs.ko.cer
                            └── bcachefs.ko.xz
```
