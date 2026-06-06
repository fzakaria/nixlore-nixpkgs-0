From: "ginkogruen" <ginkogruen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: removed outdated test patch for darwin
Date: Sat, 06 Jun 2026 03:32:47 +0000
Message-ID: <465355.c4637237828@nixpkgs.nixlore.dev>
In-Reply-To: <465355@nixpkgs.nixlore.dev>
References: <465355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465355#issuecomment-4637237828
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465355`
Commit: `fe9a4edd54445995fc385118cc7fc3b19f35a70b`

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- coredns
- kuma
- kuma-experimental

---

coredns
<pre>ok         github.com/coredns/coredns/plugin/acl   0.425s
ok      github.com/coredns/coredns/plugin/any   0.421s
ok      github.com/coredns/coredns/plugin/auto  0.425s
ok      github.com/coredns/coredns/plugin/autopath      0.433s
ok      github.com/coredns/coredns/plugin/azure 0.432s
ok      github.com/coredns/coredns/plugin/bind  0.416s
ok      github.com/coredns/coredns/plugin/bufsize       0.411s
ok      github.com/coredns/coredns/plugin/cache 1.438s
ok      github.com/coredns/coredns/plugin/cache/freq    0.312s
ok      github.com/coredns/coredns/plugin/cancel        0.460s
ok      github.com/coredns/coredns/plugin/chaos 0.415s
ok      github.com/coredns/coredns/plugin/clouddns      0.473s
ok      github.com/coredns/coredns/plugin/debug 0.417s
ok      github.com/coredns/coredns/plugin/dns64 0.420s
ok      github.com/coredns/coredns/plugin/dnssec        0.473s
--- FAIL: TestTransport (0.07s)
    io_test.go:86: Server decoder: EOF
FAIL
FAIL    github.com/coredns/coredns/plugin/dnstap        2.137s
FAIL</pre>
