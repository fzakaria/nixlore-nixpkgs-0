From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ceph: 20.2.1 -> 20.2.2
Date: Thu, 18 Jun 2026 10:28:11 +0000
Message-ID: <532516.c4741025724@nixpkgs.nixlore.dev>
In-Reply-To: <532516@nixpkgs.nixlore.dev>
References: <532516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532516#issuecomment-4741025724
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can either wait until then

It passed.

> Before backporting this I'd like to have at least one of my clusters upgraded first.

@benaryorg Makes sense, I will let you create/merge the backport then; we should remove from that then these two commits though:

```
nixos/ceph: Create /var/log/ceph to enable logging
doc/rl-2611: Mention Ceph logs generation
```
