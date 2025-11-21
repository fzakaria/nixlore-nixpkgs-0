From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.14.1 -> 0.16.1
Date: Fri, 21 Nov 2025 08:35:07 +0000
Message-ID: <461325.c3561976210@nixpkgs.nixlore.dev>
In-Reply-To: <461325@nixpkgs.nixlore.dev>
References: <461325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461325#issuecomment-3561976210
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461325`
Commit: [`a61d960fea201afcffd275202d61d49d99ff7a0a`](https://github.com/NixOS/nixpkgs/commit/a61d960fea201afcffd275202d61d49d99ff7a0a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a61d960fea201afcffd275202d61d49d99ff7a0a..pull/461325/head))
Merge: [`ac7b13910332c5baebb069da74f0f8b4fe1b60e7`](https://github.com/NixOS/nixpkgs/commit/ac7b13910332c5baebb069da74f0f8b4fe1b60e7)

Logs: https://github.com/hatch01/nixpkgs-review-gha/actions/runs/19564345540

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
            	Error Trace:	/nix/build/nix-7048-1077755190/source/agent/server_test.go:176
            	Error:      	Received unexpected error:
            	            	dial tcp :45987: connect: operation not permitted
            	Test:       	TestStartServer/good_key_still_good
2025/11/21 08:34:28 WARN Data directory not found
2025/11/21 08:34:28 INFO Root disk mountpoint=/ io=disk0
2025/11/21 08:34:28 WARN Data directory not found
2025/11/21 08:34:28 INFO Root disk mountpoint=/ io=disk0
2025/11/21 08:34:28 WARN Data directory not found
2025/11/21 08:34:28 INFO Root disk mountpoint=/ io=disk0
2025/11/21 08:34:28 WARN Data directory not found
2025/11/21 08:34:28 INFO Root disk mountpoint=/ io=disk0
2025/11/21 08:34:28 WARN Data directory not found
2025/11/21 08:34:28 INFO Root disk mountpoint=/ io=disk0
2025/11/21 08:34:28 WARN Data directory not found
2025/11/21 08:34:28 INFO Root disk mountpoint=/ io=disk0
FAIL
FAIL	github.com/henrygd/beszel/agent	2.181s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- beszel

---

Error logs: `aarch64-darwin`

beszel
<pre>        server_test.go:176:
            	Error Trace:	/nix/build/nix-5546-166643560/source/agent/server_test.go:176
            	Error:      	Received unexpected error:
            	            	dial tcp :45987: connect: operation not permitted
            	Test:       	TestStartServer/good_key_still_good
2025/11/21 08:26:36 WARN Data directory not found
2025/11/21 08:26:36 INFO Root disk mountpoint=/ io=disk0
2025/11/21 08:26:36 WARN Data directory not found
2025/11/21 08:26:36 INFO Root disk mountpoint=/ io=disk0
2025/11/21 08:26:36 WARN Data directory not found
2025/11/21 08:26:36 INFO Root disk mountpoint=/ io=disk0
2025/11/21 08:26:36 WARN Data directory not found
2025/11/21 08:26:36 INFO Root disk mountpoint=/ io=disk0
2025/11/21 08:26:36 WARN Data directory not found
2025/11/21 08:26:36 INFO Root disk mountpoint=/ io=disk0
2025/11/21 08:26:37 WARN Data directory not found
2025/11/21 08:26:37 INFO Root disk mountpoint=/ io=disk0
FAIL
FAIL	github.com/henrygd/beszel/agent	1.396s
FAIL</pre>
