From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-avahi-cname: init at 2.6.1
Date: Tue, 07 Jul 2026 13:28:33 +0000
Message-ID: <539077.c4904332189@nixpkgs.nixlore.dev>
In-Reply-To: <539077@nixpkgs.nixlore.dev>
References: <539077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539077#issuecomment-4904332189
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539077`
Commit: `71082b71f84e87e852b167828f8fbbb9a0548f30`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- go-avahi-cname

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-avahi-cname

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- go-avahi-cname

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- go-avahi-cname

---

go-avahi-cname
<pre>Building subPackage .
Building subPackage ./avahi
Building subPackage ./cmd
Running phase: checkPhase
2026/07/07 09:23:04 INFO running subdomain publisher fqdn=lab.local.
2026/07/07 09:23:04 WARN listener failed, reconnecting error=&quot;socket died&quot; delay=1ms
2026/07/07 09:23:04 INFO running subdomain publisher fqdn=lab.local.
2026/07/07 09:23:04 INFO running subdomain publisher fqdn=lab.local.
2026/07/07 09:23:04 WARN listener failed, reconnecting error=&quot;socket died&quot; delay=1h0m0s
--- FAIL: TestJoinMulticastAllInterfacesNoPanic (0.00s)
    subdomain_test.go:361: listen UDP: listen udp4 127.0.0.1:0: bind: operation not permitted
--- FAIL: TestReaderReportsUnpackError (0.00s)
    subdomain_test.go:236: listen UDP: listen udp4 127.0.0.1:0: bind: operation not permitted
--- FAIL: TestReaderClosesChannelOnContextCancel (0.00s)
    subdomain_test.go:197: listen UDP: listen udp4 127.0.0.1:0: bind: operation not permitted
--- FAIL: TestReaderReceivesMessage (0.00s)
    subdomain_test.go:136: listen UDP: listen udp4 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL    github.com/grishy/go-avahi-cname/cmd    0.210s
FAIL</pre>
