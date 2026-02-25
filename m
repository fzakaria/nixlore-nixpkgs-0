From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 2.2.0 -> 2.3.0
Date: Wed, 25 Feb 2026 17:12:54 +0000
Message-ID: <494082.c3960726635@nixpkgs.nixlore.dev>
In-Reply-To: <494082@nixpkgs.nixlore.dev>
References: <494082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494082#issuecomment-3960726635
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494082`
Commit: [`9c38151ef73d4342637bca7d3d095c725f470ba5`](https://github.com/NixOS/nixpkgs/commit/9c38151ef73d4342637bca7d3d095c725f470ba5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c38151ef73d4342637bca7d3d095c725f470ba5..pull/494082/head))
Merge: [`102d21dab90fcef269f53c00e07f2a0512465aec`](https://github.com/NixOS/nixpkgs/commit/102d21dab90fcef269f53c00e07f2a0512465aec)

Logs: https://github.com/hesiod/nixpkgs-review-gha/actions/runs/22406925225

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pocket-id

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pocket-id

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pocket-id

---

Error logs: `x86_64-darwin`

pocket-id
<pre>ok  	github.com/pocket-id/pocket-id/backend/internal/service	13.245s
ok  	github.com/pocket-id/pocket-id/backend/internal/storage	1.578s
--- FAIL: TestIsURLPrivate (0.01s)
    --- FAIL: TestIsURLPrivate/localhost_by_name (0.01s)
        ip_util_test.go:264:
            	Error Trace:	/nix/build/nix-10049-857246282/source/backend/internal/utils/ip_util_test.go:264
            	Error:      	Received unexpected error:
            	            	cannot resolve hostname
            	Test:       	TestIsURLPrivate/localhost_by_name
            	Messages:   	IsURLPrivate(http://localhost) unexpected error
    --- FAIL: TestIsURLPrivate/localhost_with_port (0.00s)
        ip_util_test.go:264:
            	Error Trace:	/nix/build/nix-10049-857246282/source/backend/internal/utils/ip_util_test.go:264
            	Error:      	Received unexpected error:
            	            	cannot resolve hostname
            	Test:       	TestIsURLPrivate/localhost_with_port
            	Messages:   	IsURLPrivate(http://localhost:8080) unexpected error
FAIL
FAIL	github.com/pocket-id/pocket-id/backend/internal/utils	1.356s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pocket-id

---

Error logs: `aarch64-darwin`

pocket-id
<pre>ok  	github.com/pocket-id/pocket-id/backend/internal/service	7.103s
ok  	github.com/pocket-id/pocket-id/backend/internal/storage	0.178s
--- FAIL: TestIsURLPrivate (0.00s)
    --- FAIL: TestIsURLPrivate/localhost_by_name (0.00s)
        ip_util_test.go:264:
            	Error Trace:	/nix/build/nix-12571-1404124832/source/backend/internal/utils/ip_util_test.go:264
            	Error:      	Received unexpected error:
            	            	cannot resolve hostname
            	Test:       	TestIsURLPrivate/localhost_by_name
            	Messages:   	IsURLPrivate(http://localhost) unexpected error
    --- FAIL: TestIsURLPrivate/localhost_with_port (0.00s)
        ip_util_test.go:264:
            	Error Trace:	/nix/build/nix-12571-1404124832/source/backend/internal/utils/ip_util_test.go:264
            	Error:      	Received unexpected error:
            	            	cannot resolve hostname
            	Test:       	TestIsURLPrivate/localhost_with_port
            	Messages:   	IsURLPrivate(http://localhost:8080) unexpected error
FAIL
FAIL	github.com/pocket-id/pocket-id/backend/internal/utils	0.435s
FAIL</pre>
