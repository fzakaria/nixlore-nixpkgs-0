From: "Green-Sky" <Green-Sky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtoxcore: 0.2.23 -> 0.2.24
Date: Tue, 03 Nov 2026 11:40:37 +0000
Message-ID: <582031.c6602846959@nixpkgs.nixlore.dev>
In-Reply-To: <582031@nixpkgs.nixlore.dev>
References: <582031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582031#issuecomment-6602846959
X-GitHub-Login: Green-Sky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin toxvpn issue is not related to this upgrade.
```
[99](https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41592772048/job/125773132920#step:6:1001)
  toxvpn> /nix/build/nix-6926-219561846/source/src/interface.cpp:4:10: fatal error: 'linux/if_tun.h' file not found
  toxvpn>     4 | #include <linux/if_tun.h>
  toxvpn>       |          ^~~~~~~~~~~~~~~~
```
