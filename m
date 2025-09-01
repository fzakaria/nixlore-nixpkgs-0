From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monado: segfault on startup
Date: Mon, 01 Sep 2025 06:08:42 +0000
Message-ID: <439075.c3240975093@nixpkgs.nixlore.dev>
In-Reply-To: <439075@nixpkgs.nixlore.dev>
References: <439075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439075#issuecomment-3240975093
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was working on bisecting this, but this makes it easier :D

There is also a downstream issue here: https://github.com/nix-community/nixpkgs-xr/issues/468

---

https://github.com/NixOS/nixpkgs/pull/419335

CC @philiptaron @ConnorBaker 

The opencv protobuf bump is causing segfaults here. Disabling OpenCV support in Monado works around this issue.

Perhaps this is just a bug in Monado, in which case we might need to open an issue upstream.
