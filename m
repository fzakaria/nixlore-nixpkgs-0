From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel: allow S.M.A.R.T monitoring
Date: Thu, 13 Nov 2025 13:47:52 +0000
Message-ID: <460730.c3527901268@nixpkgs.nixlore.dev>
In-Reply-To: <460730@nixpkgs.nixlore.dev>
References: <460730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460730#issuecomment-3527901268
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460730`
Commit: [`00771eeba274893dc4e2e208c31b97cccc1f3e7d`](https://github.com/NixOS/nixpkgs/commit/00771eeba274893dc4e2e208c31b97cccc1f3e7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00771eeba274893dc4e2e208c31b97cccc1f3e7d..pull/460730/head))
Merge: [`bbca80dd0a77b488d0da7bc5715f3a64b9af96c2`](https://github.com/NixOS/nixpkgs/commit/bbca80dd0a77b488d0da7bc5715f3a64b9af96c2)

Logs: https://github.com/hatch01/nixpkgs-review-gha/actions/runs/19332611268

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- beszel

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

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
            	Error Trace:	/nix/build/nix-9522-410436637/source/agent/server_test.go:176
            	Error:      	Received unexpected error:
            	            	dial tcp :45987: connect: operation not permitted
            	Test:       	TestStartServer/good_key_still_good
2025/11/13 13:47:19 WARN Data directory not found
2025/11/13 13:47:19 INFO Root disk mountpoint=/ io=disk0
2025/11/13 13:47:19 WARN Data directory not found
2025/11/13 13:47:19 INFO Root disk mountpoint=/ io=disk0
2025/11/13 13:47:19 WARN Data directory not found
2025/11/13 13:47:19 INFO Root disk mountpoint=/ io=disk0
2025/11/13 13:47:19 WARN Data directory not found
2025/11/13 13:47:19 INFO Root disk mountpoint=/ io=disk0
2025/11/13 13:47:19 WARN Data directory not found
2025/11/13 13:47:19 INFO Root disk mountpoint=/ io=disk0
2025/11/13 13:47:19 WARN Data directory not found
2025/11/13 13:47:19 INFO Root disk mountpoint=/ io=disk0
FAIL
FAIL	github.com/henrygd/beszel/agent	2.067s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- beszel

---

Error logs: `aarch64-darwin`

beszel
<pre>        server_test.go:176:
            	Error Trace:	/nix/build/nix-5370-692541792/source/agent/server_test.go:176
            	Error:      	Received unexpected error:
            	            	dial tcp :45987: connect: operation not permitted
            	Test:       	TestStartServer/good_key_still_good
2025/11/13 13:39:44 WARN Data directory not found
2025/11/13 13:39:44 INFO Root disk mountpoint=/ io=disk0
2025/11/13 13:39:44 WARN Data directory not found
2025/11/13 13:39:44 INFO Root disk mountpoint=/ io=disk0
2025/11/13 13:39:44 WARN Data directory not found
2025/11/13 13:39:44 INFO Root disk mountpoint=/ io=disk0
2025/11/13 13:39:44 WARN Data directory not found
2025/11/13 13:39:44 INFO Root disk mountpoint=/ io=disk0
2025/11/13 13:39:44 WARN Data directory not found
2025/11/13 13:39:44 INFO Root disk mountpoint=/ io=disk0
2025/11/13 13:39:45 WARN Data directory not found
2025/11/13 13:39:45 INFO Root disk mountpoint=/ io=disk0
FAIL
FAIL	github.com/henrygd/beszel/agent	1.371s
FAIL</pre>
