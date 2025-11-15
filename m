From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.14.1 -> 0.16.1
Date: Sat, 15 Nov 2025 12:43:09 +0000
Message-ID: <461325.c3536454938@nixpkgs.nixlore.dev>
In-Reply-To: <461325@nixpkgs.nixlore.dev>
References: <461325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461325#issuecomment-3536454938
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461325`
Commit: [`e1bb09e862256bb61c5ed50536de64bd3bcf8cf7`](https://github.com/NixOS/nixpkgs/commit/e1bb09e862256bb61c5ed50536de64bd3bcf8cf7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1bb09e862256bb61c5ed50536de64bd3bcf8cf7..pull/461325/head))
Merge: [`123a47571b2af78715fca885b9440022b2520e63`](https://github.com/NixOS/nixpkgs/commit/123a47571b2af78715fca885b9440022b2520e63)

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
            	Error Trace:	/nix/build/nix-11684-2995826785/source/agent/server_test.go:176
            	Error:      	Received unexpected error:
            	            	dial tcp :45987: connect: operation not permitted
            	Test:       	TestStartServer/good_key_still_good
2025/11/15 12:42:34 WARN Data directory not found
2025/11/15 12:42:34 INFO Root disk mountpoint=/ io=disk0
2025/11/15 12:42:34 WARN Data directory not found
2025/11/15 12:42:34 INFO Root disk mountpoint=/ io=disk0
2025/11/15 12:42:34 WARN Data directory not found
2025/11/15 12:42:34 INFO Root disk mountpoint=/ io=disk0
2025/11/15 12:42:34 WARN Data directory not found
2025/11/15 12:42:34 INFO Root disk mountpoint=/ io=disk0
2025/11/15 12:42:35 WARN Data directory not found
2025/11/15 12:42:35 INFO Root disk mountpoint=/ io=disk0
2025/11/15 12:42:35 WARN Data directory not found
2025/11/15 12:42:35 INFO Root disk mountpoint=/ io=disk0
FAIL
FAIL	github.com/henrygd/beszel/agent	2.416s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- beszel

---

Error logs: `aarch64-darwin`

beszel
<pre>        server_test.go:176:
            	Error Trace:	/nix/build/nix-6166-1428993383/source/agent/server_test.go:176
            	Error:      	Received unexpected error:
            	            	dial tcp :45987: connect: operation not permitted
            	Test:       	TestStartServer/good_key_still_good
2025/11/15 12:35:46 WARN Data directory not found
2025/11/15 12:35:46 INFO Root disk mountpoint=/ io=disk0
2025/11/15 12:35:46 WARN Data directory not found
2025/11/15 12:35:47 INFO Root disk mountpoint=/ io=disk0
2025/11/15 12:35:47 WARN Data directory not found
2025/11/15 12:35:47 INFO Root disk mountpoint=/ io=disk0
2025/11/15 12:35:47 WARN Data directory not found
2025/11/15 12:35:47 INFO Root disk mountpoint=/ io=disk0
2025/11/15 12:35:47 WARN Data directory not found
2025/11/15 12:35:47 INFO Root disk mountpoint=/ io=disk0
2025/11/15 12:35:47 WARN Data directory not found
2025/11/15 12:35:47 INFO Root disk mountpoint=/ io=disk0
FAIL
FAIL	github.com/henrygd/beszel/agent	1.455s
FAIL</pre>
