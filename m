From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mieru: 3.19.1 -> 3.20.1
Date: Thu, 02 Oct 2025 16:48:58 +0000
Message-ID: <448002.c3362148193@nixpkgs.nixlore.dev>
In-Reply-To: <448002@nixpkgs.nixlore.dev>
References: <448002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448002#issuecomment-3362148193
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448002`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/18199538724

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mieru

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mieru

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mieru

---

Error logs: `x86_64-darwin`

mieru
<pre>Building subPackage ./pkg/version
Building subPackage ./pkg/version/updater
Building subPackage ./pkg/version/updater/updaterpb
Building subPackage ./test/cmd/exampleapiclient
Building subPackage ./test/cmd/httpserver
Building subPackage ./test/cmd/sockshttpclient
Building subPackage ./test/cmd/socksudpclient
Building subPackage ./test/cmd/udpserver
buildPhase completed in 59 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestResolveTCPAddr (0.03s)
    --- FAIL: TestResolveTCPAddr/localhost (0.02s)
        dns_test.go:77: ResolveTCPAddr() error = lookup localhost on [::1]:53: dial udp [::1]:53: connect: operation not permitted, wantErr false
--- FAIL: TestResolveUDPAddr (0.00s)
    --- FAIL: TestResolveUDPAddr/localhost (0.00s)
        dns_test.go:145: ResolveUDPAddr() error = lookup localhost on [::1]:53: dial udp [::1]:53: connect: operation not permitted, wantErr false
FAIL
FAIL	github.com/enfein/mieru/v3/apis/common	0.402s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mieru

---

Error logs: `aarch64-darwin`

mieru
<pre>Building subPackage ./pkg/testtool
Building subPackage ./pkg/version
Building subPackage ./pkg/version/updater
Building subPackage ./pkg/version/updater/updaterpb
Building subPackage ./test/cmd/exampleapiclient
Building subPackage ./test/cmd/httpserver
Building subPackage ./test/cmd/sockshttpclient
Building subPackage ./test/cmd/socksudpclient
Building subPackage ./test/cmd/udpserver
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestResolveTCPAddr (0.00s)
    --- FAIL: TestResolveTCPAddr/localhost (0.00s)
        dns_test.go:77: ResolveTCPAddr() error = lookup localhost on [::1]:53: dial udp [::1]:53: connect: operation not permitted, wantErr false
--- FAIL: TestResolveUDPAddr (0.00s)
    --- FAIL: TestResolveUDPAddr/localhost (0.00s)
        dns_test.go:145: ResolveUDPAddr() error = lookup localhost on [::1]:53: dial udp [::1]:53: connect: operation not permitted, wantErr false
FAIL
FAIL	github.com/enfein/mieru/v3/apis/common	0.016s
FAIL</pre>
