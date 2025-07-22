From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix build with arrow 20
Date: Tue, 22 Jul 2025 17:56:29 +0000
Message-ID: <426609.c3104113321@nixpkgs.nixlore.dev>
In-Reply-To: <426609@nixpkgs.nixlore.dev>
References: <426609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426609#issuecomment-3104113321
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging a little into it (editing the test to show more output) I can see this here:

```text
vm-test-run-basic-single-node-ceph-cluster-bluestore-dmcrypt>     health: HEALTH_WARN
vm-test-run-basic-single-node-ceph-cluster-bluestore-dmcrypt>             3 OSD(s) have broken BlueStore compression
```

Which seems definitely broken while also seeming like it could be related to *arrow*.
I'll dig further into this when I've got some more spoons.
