From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immichframe: harden and fix tests
Date: Sun, 19 Jul 2026 02:05:35 +0000
Message-ID: <540256.c5013767962@nixpkgs.nixlore.dev>
In-Reply-To: <540256@nixpkgs.nixlore.dev>
References: <540256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540256#issuecomment-5013767962
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540256 --additional-package immichframe.tests`
Commit: `5fd45b9fbf80801bd9e62199d42a90d0b77f6ab2`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- immichframe.tests.immichframe

---

immichframe.tests.immichframe
<pre>machine # [ 2272.377815] ImmichFrame.WebApi[1264]: 26-07-19 02:05:28 info: System.Net.Http.HttpClient.ImmichApiAccountClient.ClientHandler[101] Received HTTP response headers after 17.6399ms - 200
machine # [ 2272.379792] ImmichFrame.WebApi[1264]: 26-07-19 02:05:28 info: System.Net.Http.HttpClient.ImmichApiAccountClient.LogicalHandler[101] End processing HTTP request after 17.722ms - 200
machine # [ 2272.414736] ImmichFrame.WebApi[1264]: 26-07-19 02:05:28 info: System.Net.Http.HttpClient.ImmichApiAccountClient.LogicalHandler[100] Start processing HTTP request GET http://localhost:2283/api/assets/c1ddf1a1-34e3-4a9a-af6f-320a47d849de
machine # [ 2272.417274] ImmichFrame.WebApi[1264]: 26-07-19 02:05:28 info: System.Net.Http.HttpClient.ImmichApiAccountClient.ClientHandler[100] Sending HTTP request GET http://localhost:2283/api/assets/c1ddf1a1-34e3-4a9a-af6f-320a47d849de
machine # [ 2272.434082] ImmichFrame.WebApi[1264]: 26-07-19 02:05:28 info: System.Net.Http.HttpClient.ImmichApiAccountClient.ClientHandler[101] Received HTTP response headers after 20.1936ms - 200
machine # [ 2272.436147] ImmichFrame.WebApi[1264]: 26-07-19 02:05:28 info: System.Net.Http.HttpClient.ImmichApiAccountClient.LogicalHandler[101] End processing HTTP request after 20.2746ms - 200
machine # [ 2272.469689] ImmichFrame.WebApi[1264]: 26-07-19 02:05:28 info: System.Net.Http.HttpClient.ImmichApiAccountClient.LogicalHandler[100] Start processing HTTP request GET http://localhost:2283/api/faces?id=c1ddf1a1-34e3-4a9a-af6f-320a47d849de
machine # [ 2272.472112] ImmichFrame.WebApi[1264]: 26-07-19 02:05:28 info: System.Net.Http.HttpClient.ImmichApiAccountClient.ClientHandler[100] Sending HTTP request GET http://localhost:2283/api/faces?id=c1ddf1a1-34e3-4a9a-af6f-320a47d849de
machine # [ 2272.489094] ImmichFrame.WebApi[1264]: 26-07-19 02:05:28 info: System.Net.Http.HttpClient.ImmichApiAccountClient.ClientHandler[101] Received HTTP response headers after 16.4034ms - 200
machine # [ 2272.491079] ImmichFrame.WebApi[1264]: 26-07-19 02:05:28 info: System.Net.Http.HttpClient.ImmichApiAccountClient.LogicalHandler[101] End processing HTTP request after 16.5912ms - 200
machine: Last OCR attempt failed. Text was: [&#x27;\x0c&#x27;, &#x27;\x0c&#x27;, &#x27;\x0c&#x27;]
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 74, in &lt;module&gt;
!!!     machine.wait_for_text(&#x27;with NixOS tests&#x27;)
!!!
!!! RequestedAssertionFailed: action timed out after 2187.52 seconds (timeout=900)
cleanup
kill QemuMachine (pid 47)
machine # qemu-system-x86_64: terminating on signal 15 from pid 41 (/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/bin/python3.14)
(finished: cleanup, in 0.28 seconds)</pre>
