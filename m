From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: multiple fixes
Date: Sat, 03 Oct 2026 14:37:24 +0000
Message-ID: <569264.c5970167737@nixpkgs.nixlore.dev>
In-Reply-To: <569264@nixpkgs.nixlore.dev>
References: <569264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569264#issuecomment-5970167737
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [ceph-multi-node-bluestore-cephfs](https://hydra.cloud.bsocat.net/build/1270171) is the only one that fails

It hit the 1h test timeout, I just restarted it and it passed in like two minutes.
Assuming it failed due to contention with the other two tests.
I did run the same tests locally yesterday and they passed so that's pretty likely.

> but doesn't show the logs.

Again, IPv6 :3
