From: "parisseb" <parisseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Sat, 22 Nov 2025 19:00:10 +0000
Message-ID: <463804.c3566970172@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3566970172
X-GitHub-Login: parisseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it mean I should add in first.h:
```
#ifdef __clang__
#define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_NONE
#endif
```
or add -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_NONE in configure.ac?

And yes, in the future, when I see some "offending" code, I can (slowly) make changes! But keeping the flag might still make sense for speed...
Thanks!
