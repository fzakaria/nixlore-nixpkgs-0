From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebrowser-quantum: 1.3.3-stable -> 1.4.0-stable
Date: Wed, 24 Jun 2026 14:22:51 +0000
Message-ID: <533347.c4790270341@nixpkgs.nixlore.dev>
In-Reply-To: <533347@nixpkgs.nixlore.dev>
References: <533347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533347#issuecomment-4790270341
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533347`
Commit: `99bfa58adb52e3bf3147c1f38cb4d13de44024a2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- filebrowser-quantum

---

Error logs: `x86_64-linux`

filebrowser-quantum
<pre>    json_timing_test.go:274: notauser (valid=false): mean=4.0430ms, stddev=1.2120ms, min=3.3920ms, max=6.4670ms
    json_timing_test.go:274: fakeadmin (valid=false): mean=4.0300ms, stddev=0.8230ms, min=3.3940ms, max=5.4570ms
    json_timing_test.go:300:
        === Summary ===
    json_timing_test.go:301: Valid users average: 4.5960ms
    json_timing_test.go:302: Invalid users average: 5.1220ms
    json_timing_test.go:307: Difference: -0.5258ms (11.44%)
    json_timing_test.go:318: ✓ No timing attack vulnerability detected (difference: 11.44% &lt; threshold: 20.00%)
    json_timing_test.go:337: OUTLIER DETECTED: invaliduser deviates by 32.20% from overall mean (6.5400ms vs 4.9470ms)
2026/06/24 14:07:55 [DEBUG] Successfully verified JWT token for user: testuser
2026/06/24 14:07:55 [DEBUG] JWT token verification failed: Token is expired
2026/06/24 14:07:55 [DEBUG] JWT token verification failed: signature is invalid
2026/06/24 14:07:55 [DEBUG] Successfully verified JWT token for user: testuser
2026/06/24 14:07:55 [DEBUG] Successfully verified JWT token for user: ec-user
2026/06/24 14:07:56 [DEBUG] Successfully verified JWT token for user: rsa-user
2026/06/24 14:07:56 [DEBUG] JWT token verification failed: ECDSA public key curve does not match algorithm ES256
2026/06/24 14:07:56 [DEBUG] Successfully verified JWT token for user: cert-user
FAIL
FAIL	github.com/gtsteffaniak/filebrowser/backend/auth	1.274s
FAIL</pre>
