From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse2: fix aarch64 patch hash
Date: Sun, 31 May 2026 17:30:08 +0000
Message-ID: <526429.c4587496305@nixpkgs.nixlore.dev>
In-Reply-To: <526429@nixpkgs.nixlore.dev>
References: <526429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526429#issuecomment-4587496305
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and it seems to be wrongly converted to a SRI hash (#516786)

```
$ nix hash to-sri 1w4j6f1awjrycycpvmlv0x5v9gprllh4dnbjxl4dyl2jgbkaw6pa --type sha256
sha256-6hqu5npSUN8I7XLZRiCl+b60Sweb1n2ZZz5LroIzkvA= 
```
