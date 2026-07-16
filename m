From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Override arrow-cpp 24 -> 23 to fix build
Date: Thu, 16 Jul 2026 00:07:37 +0000
Message-ID: <542348.c4986517303@nixpkgs.nixlore.dev>
In-Reply-To: <542348@nixpkgs.nixlore.dev>
References: <542348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542348#issuecomment-4986517303
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `vm-test-run-basic-single-node-ceph-cluster-deprecated-filestore` timed out after 900 seconds at

```
monA: (finished: must succeed: ceph config set mgr mgr/dashboard/server_port 8080, in 0.75 seconds)
monA: waiting for TCP port 8080 on localhost
```
