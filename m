From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plakar: fix build by using buildGo125Module; install manpages
Date: Thu, 16 Apr 2026 09:14:06 +0000
Message-ID: <510533.c4258802069@nixpkgs.nixlore.dev>
In-Reply-To: <510533@nixpkgs.nixlore.dev>
References: <510533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510533#issuecomment-4258802069
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510533`
Commit: [`c9a8fd04308bd51034e15c5bc942bcfc5bb5e952`](https://github.com/NixOS/nixpkgs/commit/c9a8fd04308bd51034e15c5bc942bcfc5bb5e952) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9a8fd04308bd51034e15c5bc942bcfc5bb5e952..pull/510533/head))
Merge: [`91535d48dac183585f15fdcdcb981740f0f9952b`](https://github.com/NixOS/nixpkgs/commit/91535d48dac183585f15fdcdcb981740f0f9952b)

Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/24501368336

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- plakar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- plakar

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- plakar

---

Error logs: `x86_64-darwin`

plakar
<pre>ok  	github.com/PlakarKorp/plakar/subcommands/help	2.391s
ok  	github.com/PlakarKorp/plakar/subcommands/info	1.992s
ok  	github.com/PlakarKorp/plakar/subcommands/locate	1.929s
ok  	github.com/PlakarKorp/plakar/subcommands/ls	2.061s
ok  	github.com/PlakarKorp/plakar/subcommands/maintenance	1.871s
?   	github.com/PlakarKorp/plakar/subcommands/mount	[no test files]
ok  	github.com/PlakarKorp/plakar/subcommands/prune	2.168s
ok  	github.com/PlakarKorp/plakar/subcommands/ptar	2.117s
ok  	github.com/PlakarKorp/plakar/subcommands/restore	2.015s
ok  	github.com/PlakarKorp/plakar/subcommands/rm	2.014s
--- FAIL: TestExecuteCmdServerDefault (0.32s)
    server_test.go:65:
        	Error Trace:	/nix/build/nix-5111-75266599/source/subcommands/server/server_test.go:65
        	Error:      	Received unexpected error:
        	            	Get &quot;http://localhost:12345/&quot;: dial tcp: lookup localhost: no such host
        	Test:       	TestExecuteCmdServerDefault
        	Messages:   	making request
FAIL
FAIL	github.com/PlakarKorp/plakar/subcommands/server	2.009s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- plakar

---

Error logs: `aarch64-darwin`

plakar
<pre>ok  	github.com/PlakarKorp/plakar/subcommands/help	0.130s
ok  	github.com/PlakarKorp/plakar/subcommands/info	0.250s
ok  	github.com/PlakarKorp/plakar/subcommands/locate	0.164s
ok  	github.com/PlakarKorp/plakar/subcommands/ls	0.256s
ok  	github.com/PlakarKorp/plakar/subcommands/maintenance	0.124s
?   	github.com/PlakarKorp/plakar/subcommands/mount	[no test files]
ok  	github.com/PlakarKorp/plakar/subcommands/prune	0.302s
ok  	github.com/PlakarKorp/plakar/subcommands/ptar	0.222s
ok  	github.com/PlakarKorp/plakar/subcommands/restore	0.270s
ok  	github.com/PlakarKorp/plakar/subcommands/rm	0.297s
--- FAIL: TestExecuteCmdServerDefault (0.20s)
    server_test.go:65:
        	Error Trace:	/nix/build/nix-63868-501195545/source/subcommands/server/server_test.go:65
        	Error:      	Received unexpected error:
        	            	Get &quot;http://localhost:12345/&quot;: dial tcp: lookup localhost: no such host
        	Test:       	TestExecuteCmdServerDefault
        	Messages:   	making request
FAIL
FAIL	github.com/PlakarKorp/plakar/subcommands/server	0.217s
FAIL</pre>
