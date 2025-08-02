From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] etcd_3_5: 3.5.21 -> 3.5.22
Date: Sat, 02 Aug 2025 13:08:37 +0000
Message-ID: <430176.c3146493188@nixpkgs.nixlore.dev>
In-Reply-To: <430176@nixpkgs.nixlore.dev>
References: <430176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430176#issuecomment-3146493188
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I think those darwin errors are more-or-less expected:
```
etcdserver> --- FAIL: TestStartEtcdWrongToken (0.00s)
etcdserver>     serve_test.go:52: expected auth: invalid auth options, got listen unix localhost:15452000001: bind: operation not permitted
etcdserver> FAIL
etcdserver> FAIL        go.etcd.io/etcd/server/v3/embed 0.021s
etcdserver> FAIL
```
