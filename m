From: "TheRedstoneDEV-DE" <TheRedstoneDEV-DE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumkv1: 1.3.2 -> 1.4.1
Date: Sun, 15 Mar 2026 15:35:49 +0000
Message-ID: <497547.c4063241205@nixpkgs.nixlore.dev>
In-Reply-To: <497547@nixpkgs.nixlore.dev>
References: <497547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497547#issuecomment-4063241205
X-GitHub-Login: TheRedstoneDEV-DE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well when I try to test it standalone (drumkv1_jack), I get a segfault at
```c++
0x00007ffff642f22f in void doActivate<false>(QObject*, int, void**) () from /nix/store/w4q31b93w262q2b75ri3jc7m3xd4i31h-qtbase-6.10.2/lib/libQt6Core.so.6
```
This might be an issue with my setup though, I'm going to be investigating this a bit more (Qt version mismatch maybe?)...
Edit: This also happens with the LV2 plugin version too...
