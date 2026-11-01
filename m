From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_44, electron_44-bin, electron-chromedriver_44: 44.9.3 -> 44.10.0
Date: Sun, 01 Nov 2026 20:52:42 +0000
Message-ID: <580957.c6563729134@nixpkgs.nixlore.dev>
In-Reply-To: <580957@nixpkgs.nixlore.dev>
References: <580957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580957#issuecomment-6563729134
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for helping to bump the electron version. I created https://github.com/NixOS/nixpkgs/pull/581928 to bump both electron_43 and electron_44. With the following commands you can update all versions in the future:
```
./pkgs/development/tools/electron/update.py update-all --commit
./pkgs/development/tools/electron/binary/update.py update-all --commit
```
