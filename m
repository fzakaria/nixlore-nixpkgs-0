From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg: `withCudaLLVM` leaks Clang into the runtime closure
Date: Sun, 26 Jul 2026 06:39:11 +0000
Message-ID: <545194.c5082393696@nixpkgs.nixlore.dev>
In-Reply-To: <545194@nixpkgs.nixlore.dev>
References: <545194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545194#issuecomment-5082393696
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can confirm without Cuda set up (although my increase is only 900 MB). fragment from `dix /run/current-system ./result`:
```
ADDED
[A.] clang                          21.1.8-lib, 21.1.8, +864 MiB
[A.] cmark-gfm                      0.29.0.gfm.13, +1.17 MiB
[A.] pam.d                          <none>, +31.4 KiB
```
