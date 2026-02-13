From: "pixelb" <pixelb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: 9.9 -> 9.10
Date: Fri, 13 Feb 2026 19:36:32 +0000
Message-ID: <487081.c3899040726@nixpkgs.nixlore.dev>
In-Reply-To: <487081@nixpkgs.nixlore.dev>
References: <487081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487081#issuecomment-3899040726
X-GitHub-Login: pixelb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also unable to build anything on staging due to this test failure. `stdenv` in particular.

@philiptaron  can you determine which test is hanging?
If it's very reproducible for you, perhaps you could add the following to the top of `tests/tail/overlay-headers.sh` to see if that's the problematic one.
```
skip_ 'avoiding potential hang'
```
