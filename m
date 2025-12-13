From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] xorg.xf86video{glide,glint,newport,tga,wsfb}: remove broken xorg video drivers packages && xorg.xf86video{ark,geode,i128,s3virge,v4l,vodoo}: don't mark as broken anymore
Date: Sat, 13 Dec 2025 01:09:38 +0000
Message-ID: <470311.c3648676978@nixpkgs.nixlore.dev>
In-Reply-To: <470311@nixpkgs.nixlore.dev>
References: <470311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470311#issuecomment-3648676978
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470311`
Commit: `67eae401d8e68c41577e5976d8347ab189a64214`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- xorg.xf86videov4l

---

Error logs: `aarch64-darwin`

xorg.xf86videov4l
<pre>Perhaps you should add the directory containing `xorg-server.pc&#x27;
to the PKG_CONFIG_PATH environment variable
No package &#x27;xorg-server&#x27; found
checking if RANDR is defined... no
Package xorg-server was not found in the pkg-config search path.
Perhaps you should add the directory containing `xorg-server.pc&#x27;
to the PKG_CONFIG_PATH environment variable
No package &#x27;xorg-server&#x27; found
checking if XV is defined... no
checking for XORG... no
configure: error: Package requirements (xorg-server &gt;= 1.0.99.901 xproto ) were not met:

No package &#x27;xorg-server&#x27; found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables XORG_CFLAGS
and XORG_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.</pre>
