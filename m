From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd.compat: Fix cross-compilation from darwin
Date: Mon, 15 Sep 2025 05:22:06 +0000
Message-ID: <435590.c3290531574@nixpkgs.nixlore.dev>
In-Reply-To: <435590@nixpkgs.nixlore.dev>
References: <435590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435590#issuecomment-3290531574
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435590`
Commit: [`dfa2862afce7e94350b912822891abdd3e1769ef`](https://github.com/NixOS/nixpkgs/commit/dfa2862afce7e94350b912822891abdd3e1769ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dfa2862afce7e94350b912822891abdd3e1769ef..pull/435590/head))
Merge: [`5c5c03feacd05de4dae2d5881903577e086c802c`](https://github.com/NixOS/nixpkgs/commit/5c5c03feacd05de4dae2d5881903577e086c802c)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/17722353662

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- aws-sso-cli
- tests.build-environment-info

  :white_check_mark: 5 packages built:

- getent (unixtools.getent)
- goss
- kn
- nix-top
- prometheus-php-fpm-exporter

---

Error logs: `x86_64-darwin`

aws-sso-cli
<pre>testing.tRunner.func1.2({0x10489c020, 0xc0000a0050})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1875 +0x35b
panic({0x10489c020?, 0xc0000a0050?})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x10492e240, 0x104929d08})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/synfinatic/aws-sso-cli/internal/ecs/client.TestECSClientSubmitCredsPass(0xc0001fd880)
	/nix/build/nix-build-aws-sso-cli-2.1.0.drv-18743-110265050/source/internal/ecs/client/client_test.go:138 +0x3e
testing.tRunner(0xc0001fd880, 0x104929c38)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/synfinatic/aws-sso-cli/internal/ecs/client	0.685s
FAIL</pre>

tests.build-environment-info
<pre>	ProductVersion = &quot;15.6&quot;;
	iOSSupportVersion = &quot;18.6&quot;;
}
:: id
uid=352(_nixbld2) gid=350(nixbld) groups=350(nixbld)
:: getent passwd _nixbld2
_nixbld2:********:352:350:Nix build user 2:/var/empty:/sbin/nologin
:: ulimit -a
core file size              (blocks, -c) 0
data seg size               (kbytes, -d) unlimited
file size                   (blocks, -f) unlimited
max locked memory           (kbytes, -l) unlimited
max memory size             (kbytes, -m) unlimited
open files                          (-n) 1048576
pipe size                (512 bytes, -p) 1
stack size                  (kbytes, -s) 8176
cpu time                   (seconds, -t) unlimited
max user processes                  (-u) 1333
virtual memory              (kbytes, -v) unlimited
:: exit 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- aws-sso-cli
- tests.build-environment-info

  :white_check_mark: 5 packages built:

- getent (unixtools.getent)
- goss
- kn
- nix-top
- prometheus-php-fpm-exporter

---

Error logs: `aarch64-darwin`

aws-sso-cli
<pre>testing.tRunner.func1.2({0x1029b2ee0, 0x14000200050})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1875 +0x31c
panic({0x1029b2ee0?, 0x14000200050?})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x102a44ea0, 0x102a40968})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/synfinatic/aws-sso-cli/internal/ecs/client.TestECSClientSubmitCredsPass(0x140000efdc0)
	/nix/build/nix-build-aws-sso-cli-2.1.0.drv-6125-2457919365/source/internal/ecs/client/client_test.go:138 +0x3c
testing.tRunner(0x140000efdc0, 0x102a40898)
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/synfinatic/aws-sso-cli/internal/ecs/client	0.035s
FAIL</pre>

tests.build-environment-info
<pre>	ProductVersion = &quot;15.6&quot;;
	iOSSupportVersion = &quot;18.6&quot;;
}
:: id
uid=352(_nixbld2) gid=350(nixbld) groups=350(nixbld)
:: getent passwd _nixbld2
_nixbld2:********:352:350:Nix build user 2:/var/empty:/sbin/nologin
:: ulimit -a
core file size              (blocks, -c) 0
data seg size               (kbytes, -d) unlimited
file size                   (blocks, -f) unlimited
max locked memory           (kbytes, -l) unlimited
max memory size             (kbytes, -m) unlimited
open files                          (-n) 1048576
pipe size                (512 bytes, -p) 1
stack size                  (kbytes, -s) 8176
cpu time                   (seconds, -t) unlimited
max user processes                  (-u) 1333
virtual memory              (kbytes, -v) unlimited
:: exit 1</pre>
