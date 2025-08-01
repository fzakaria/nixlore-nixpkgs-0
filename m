From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windows.pthreads: Remove win32-pthreads, exclusively use mingwW64 pthreads
Date: Fri, 01 Aug 2025 20:49:41 +0000
Message-ID: <430165.c3145738703@nixpkgs.nixlore.dev>
In-Reply-To: <430165@nixpkgs.nixlore.dev>
References: <430165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430165#issuecomment-3145738703
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/6ca6bcc7-33c1-45be-afc8-8dc0b78b73d1

https://github.com/user-attachments/assets/52f20366-e4a5-42d7-9bde-5f13296020e9

https://github.com/user-attachments/assets/d0ca6d3a-2644-4057-9b0a-cc205e5daed2

xorg.libxcb does not have windows in its supported platforms. It fails to build due to `Wincompatible-pointer-types` at xcb_util.c:363:46

python313 and python312 both are marked as broken for Windows.
https://github.com/user-attachments/assets/2dc32ed0-e185-434b-a852-afe255d99e1b

rocksdb fails to build with:
```
/nix/store/3ms8w06dfw0vsij2af9awfg9q03wvgw2-mcfgthread-x86_64-w64-mingw32-1.9.2-dev/include/mcfgthread/fwd.h:24:4: error: #error Please define `_WIN32_WINNT` to at least Windows 7.
```
