From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: MinGW cross-compiler with useLLVM = true
Date: Fri, 03 Apr 2026 17:52:41 +0000
Message-ID: <506348.c4184498244@nixpkgs.nixlore.dev>
In-Reply-To: <506348@nixpkgs.nixlore.dev>
References: <506348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506348#issuecomment-4184498244
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there I am a person from the windows packing and enablement team (@NixOS/windows-core). It seems like mingw_w64 has forgoten to add [windows.pthreads](https://search.nixos.org/packages?channel=unstable&query=windows.&show=windows.pthreads). ~~But I am not sure if this is included by stdenv by default, but I will do some further investigating/digging to find out what we have done wrong.~~ I will assign myself to this issue so It doesn't get lost in my list somewhere.
