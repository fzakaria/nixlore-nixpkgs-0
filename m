From: "Plamper" <Plamper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.copyous: fix dependencies
Date: Wed, 04 Mar 2026 19:52:41 +0000
Message-ID: <469919.c3999893952@nixpkgs.nixlore.dev>
In-Reply-To: <469919@nixpkgs.nixlore.dev>
References: <469919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469919#issuecomment-3999893952
X-GitHub-Login: Plamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got the update and now my shell crashes to GDM when I enable copyous. According to dmesg there is a segfault in Gda. I don't know how to debug this further
```
[  149.923549] gdaWrkrTh0[8541]: segfault at 0 ip 0000000000000000 sp 00007f7a17ffe378 error 14 likely on CPU 15 (core 3, socket 0)
