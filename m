From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] practrand: init at 0.96
Date: Wed, 22 Jul 2026 15:06:30 +0000
Message-ID: <544318.c5047873289@nixpkgs.nixlore.dev>
In-Reply-To: <544318@nixpkgs.nixlore.dev>
References: <544318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544318#issuecomment-5047873289
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source format makes it hard to link to files, but in `src/platform_specifics.cpp` is
```c
#ifdef __GNUC__
#include <x86intrin.h>
#endif
```
This library doesn't exist on ARM machines.  You can maybe patch it here, but it's definitely more of an upstream issue.
