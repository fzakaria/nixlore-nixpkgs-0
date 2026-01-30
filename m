From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ada: build shared libs
Date: Fri, 30 Jan 2026 23:38:14 +0000
Message-ID: <484308.c3826456370@nixpkgs.nixlore.dev>
In-Reply-To: <484308@nixpkgs.nixlore.dev>
References: <484308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484308#issuecomment-3826456370
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ldd result/bin/node | grep ada
	libada.so.3 => /nix/store/xk129xq4xygiypspw46dn10pflz42hg8-ada-3.4.2/lib/libada.so.3 (0x00007f08b6e5a000)
```
