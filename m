From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mieru: 3.19.1 -> 3.19.2
Date: Wed, 10 Sep 2025 12:33:51 +0000
Message-ID: <441747.c3274763378@nixpkgs.nixlore.dev>
In-Reply-To: <441747@nixpkgs.nixlore.dev>
References: <441747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441747#issuecomment-3274763378
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441747`
Commit: [`8a3fc75c911134f9ab389d2a9e2712a171ec02b0`](https://github.com/NixOS/nixpkgs/commit/8a3fc75c911134f9ab389d2a9e2712a171ec02b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a3fc75c911134f9ab389d2a9e2712a171ec02b0..pull/441747/head))
Merge: [`4bdc327dc28c7e0093afee1abbff4e8bd8064a0b`](https://github.com/NixOS/nixpkgs/commit/4bdc327dc28c7e0093afee1abbff4e8bd8064a0b)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/17613634551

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
buildPhase completed in 57 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestResolveTCPAddr (0.02s)
    --- FAIL: TestResolveTCPAddr/localhost (0.02s)
        dns_test.go:77: ResolveTCPAddr() error = lookup localhost on [::1]:53: dial udp [::1]:53: connect: operation not permitted, wantErr false
--- FAIL: TestResolveUDPAddr (0.00s)
    --- FAIL: TestResolveUDPAddr/localhost (0.00s)
        dns_test.go:145: ResolveUDPAddr() error = lookup localhost on [::1]:53: dial udp [::1]:53: connect: operation not permitted, wantErr false
FAIL
FAIL	github.com/enfein/mieru/v3/apis/common	0.404s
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
FAIL	github.com/enfein/mieru/v3/apis/common	0.022s
FAIL</pre>
