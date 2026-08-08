From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: 1.10.3 -> 1.11.0
Date: Sat, 08 Aug 2026 20:49:26 +0000
Message-ID: <544998.c5228078624@nixpkgs.nixlore.dev>
In-Reply-To: <544998@nixpkgs.nixlore.dev>
References: <544998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544998#issuecomment-5228078624
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
allowToLighthouse: (finished: must fail: ping -c3 -W1 10.0.100.3, in 3.08 seconds)
allowToLighthouse: must fail: ping -c3 -W1 2001:db8::3
allowToLighthouse: (finished: must fail: ping -c3 -W1 2001:db8::3, in 3.13 seconds)
allowAny: waiting for success: ping -c1 -W1 10.0.100.3
!!! Traceback (most recent call last):
!!!   File "<string>", line 320, in <module>
!!!     allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.3", timeout=10)
!!!
!!! RequestedAssertionFailed: action timed out after 10.28 seconds (timeout=10)
```
I was just reviewing this and got the same result, good timing
