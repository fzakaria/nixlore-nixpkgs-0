From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel: 0.12.3 -> 0.13.2
Date: Tue, 07 Oct 2025 10:43:35 +0000
Message-ID: <449260.c3376318335@nixpkgs.nixlore.dev>
In-Reply-To: <449260@nixpkgs.nixlore.dev>
References: <449260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449260#issuecomment-3376318335
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449260`
Commit: [`e721fad00a3e3ab065b909feb0e971d972eeb0ab`](https://github.com/NixOS/nixpkgs/commit/e721fad00a3e3ab065b909feb0e971d972eeb0ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e721fad00a3e3ab065b909feb0e971d972eeb0ab..pull/449260/head))
Merge: [`9cd041dec0a3112d2f24bae737ed2b2a95a6ff85`](https://github.com/NixOS/nixpkgs/commit/9cd041dec0a3112d2f24bae737ed2b2a95a6ff85)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18307645191

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- beszel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- beszel

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- beszel

---

Error logs: `x86_64-darwin`

beszel
<pre>        server_test.go:176:
            	Error Trace:	/nix/build/nix-10783-1171350252/source/agent/server_test.go:176
            	Error:      	Received unexpected error:
            	            	dial tcp :45987: connect: operation not permitted
            	Test:       	TestStartServer/good_key_still_good
2025/10/07 10:43:06 WARN Data directory not found
2025/10/07 10:43:06 INFO Root disk mountpoint=/ io=disk0
2025/10/07 10:43:06 WARN Data directory not found
2025/10/07 10:43:06 INFO Root disk mountpoint=/ io=disk0
2025/10/07 10:43:06 WARN Data directory not found
2025/10/07 10:43:06 INFO Root disk mountpoint=/ io=disk0
2025/10/07 10:43:06 WARN Data directory not found
2025/10/07 10:43:06 INFO Root disk mountpoint=/ io=disk0
2025/10/07 10:43:06 WARN Data directory not found
2025/10/07 10:43:06 INFO Root disk mountpoint=/ io=disk0
2025/10/07 10:43:06 WARN Data directory not found
2025/10/07 10:43:06 INFO Root disk mountpoint=/ io=disk0
FAIL
FAIL	github.com/henrygd/beszel/agent	1.916s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- beszel

---

Error logs: `aarch64-darwin`

beszel
<pre>        server_test.go:176:
            	Error Trace:	/nix/build/nix-7831-2689471606/source/agent/server_test.go:176
            	Error:      	Received unexpected error:
            	            	dial tcp :45987: connect: operation not permitted
            	Test:       	TestStartServer/good_key_still_good
2025/10/07 10:39:32 WARN Data directory not found
2025/10/07 10:39:32 INFO Root disk mountpoint=/ io=disk0
2025/10/07 10:39:32 WARN Data directory not found
2025/10/07 10:39:32 INFO Root disk mountpoint=/ io=disk0
2025/10/07 10:39:32 WARN Data directory not found
2025/10/07 10:39:32 INFO Root disk mountpoint=/ io=disk0
2025/10/07 10:39:32 WARN Data directory not found
2025/10/07 10:39:32 INFO Root disk mountpoint=/ io=disk0
2025/10/07 10:39:32 WARN Data directory not found
2025/10/07 10:39:32 INFO Root disk mountpoint=/ io=disk0
2025/10/07 10:39:32 WARN Data directory not found
2025/10/07 10:39:32 INFO Root disk mountpoint=/ io=disk0
FAIL
FAIL	github.com/henrygd/beszel/agent	0.676s
FAIL</pre>
