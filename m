From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.14.1 -> 0.16.1
Date: Fri, 14 Nov 2025 21:57:17 +0000
Message-ID: <461325.c3534783954@nixpkgs.nixlore.dev>
In-Reply-To: <461325@nixpkgs.nixlore.dev>
References: <461325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461325#issuecomment-3534783954
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461325`
Commit: [`66b67cba37c6492f7b9b5d3e346edf5769f68722`](https://github.com/NixOS/nixpkgs/commit/66b67cba37c6492f7b9b5d3e346edf5769f68722) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/66b67cba37c6492f7b9b5d3e346edf5769f68722..pull/461325/head))
Merge: [`791e1414ee0efa90f0ce4e4d68069bc951504618`](https://github.com/NixOS/nixpkgs/commit/791e1414ee0efa90f0ce4e4d68069bc951504618)

Logs: https://github.com/hatch01/nixpkgs-review-gha/actions/runs/19378362045

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- beszel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- beszel

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- beszel

---

Error logs: `x86_64-darwin`

beszel
<pre>        server_test.go:176:
            	Error Trace:	/nix/build/nix-14800-2566519173/source/agent/server_test.go:176
            	Error:      	Received unexpected error:
            	            	dial tcp :45987: connect: operation not permitted
            	Test:       	TestStartServer/good_key_still_good
2025/11/14 21:56:38 WARN Data directory not found
2025/11/14 21:56:38 INFO Root disk mountpoint=/ io=disk0
2025/11/14 21:56:38 WARN Data directory not found
2025/11/14 21:56:38 INFO Root disk mountpoint=/ io=disk0
2025/11/14 21:56:38 WARN Data directory not found
2025/11/14 21:56:38 INFO Root disk mountpoint=/ io=disk0
2025/11/14 21:56:38 WARN Data directory not found
2025/11/14 21:56:38 INFO Root disk mountpoint=/ io=disk0
2025/11/14 21:56:38 WARN Data directory not found
2025/11/14 21:56:38 INFO Root disk mountpoint=/ io=disk0
2025/11/14 21:56:39 WARN Data directory not found
2025/11/14 21:56:39 INFO Root disk mountpoint=/ io=disk0
FAIL
FAIL	github.com/henrygd/beszel/agent	2.161s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- beszel

---

Error logs: `aarch64-darwin`

beszel
<pre>        server_test.go:176:
            	Error Trace:	/nix/build/nix-7781-523561697/source/agent/server_test.go:176
            	Error:      	Received unexpected error:
            	            	dial tcp :45987: connect: operation not permitted
            	Test:       	TestStartServer/good_key_still_good
2025/11/14 21:50:42 WARN Data directory not found
2025/11/14 21:50:42 INFO Root disk mountpoint=/ io=disk0
2025/11/14 21:50:42 WARN Data directory not found
2025/11/14 21:50:42 INFO Root disk mountpoint=/ io=disk0
2025/11/14 21:50:42 WARN Data directory not found
2025/11/14 21:50:42 INFO Root disk mountpoint=/ io=disk0
2025/11/14 21:50:43 WARN Data directory not found
2025/11/14 21:50:43 INFO Root disk mountpoint=/ io=disk0
2025/11/14 21:50:43 WARN Data directory not found
2025/11/14 21:50:43 INFO Root disk mountpoint=/ io=disk0
2025/11/14 21:50:43 WARN Data directory not found
2025/11/14 21:50:43 INFO Root disk mountpoint=/ io=disk0
FAIL
FAIL	github.com/henrygd/beszel/agent	1.321s
FAIL</pre>
