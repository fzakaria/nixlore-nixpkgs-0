From: "yipfluoric" <yipfluoric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nordvpn: add meshnet support
Date: Wed, 11 Nov 2026 19:47:34 +0000
Message-ID: <576413.c6805675590@nixpkgs.nixlore.dev>
In-Reply-To: <576413@nixpkgs.nixlore.dev>
References: <576413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576413#issuecomment-6805675590
X-GitHub-Login: yipfluoric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is broken potentially due to the pr related to https://github.com/NixOS/nixpkgs/issues/570938
```
       >   AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
       >   Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_US
```
is what it spits out for libtelio currently but https://github.com/NixOS/nixpkgs/pull/537108/changes may be useful to pick out any other potential ones.
