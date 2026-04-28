From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teapot: fix build
Date: Tue, 28 Apr 2026 14:42:50 +0000
Message-ID: <513461.r4189828751@nixpkgs.nixlore.dev>
In-Reply-To: <513461@nixpkgs.nixlore.dev>
References: <513461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513461#pullrequestreview-4189828751
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
NIX_CFLAGS_COMPILE = "-I${libtirpc.dev}/include/tirpc";
NIX_LDFLAGS = "-ltirpc"
```
wouldn't  this be better here? calling `toString` on  a array seems kinda unnecessary here.
