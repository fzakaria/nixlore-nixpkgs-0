From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] litellm: 1.80.0 -> 1.81.14
Date: Tue, 17 Mar 2026 08:51:18 +0000
Message-ID: <497015.c4073312367@nixpkgs.nixlore.dev>
In-Reply-To: <497015@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015#issuecomment-4073312367
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497015 --package nixosTests.litellm`
Commit: [`fe52420740eae3ab4afa540c0c0c0aef849e73c8`](https://github.com/NixOS/nixpkgs/commit/fe52420740eae3ab4afa540c0c0c0aef849e73c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe52420740eae3ab4afa540c0c0c0aef849e73c8..pull/497015/head))
Merge: [`8bc2732cc02722396bd64fb5b6c0691ef174379a`](https://github.com/NixOS/nixpkgs/commit/8bc2732cc02722396bd64fb5b6c0691ef174379a)

Logs: https://github.com/yzx9/nixpkgs-review-gha/actions/runs/23185315024

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.litellm

---

Error logs: `x86_64-linux`

nixosTests.litellm
<pre>machine # [   35.850545] litellm[811]:   File &quot;/nix/store/g5lnw7k6ygfjwlcsfh5lqd9p4424y44z-python3.13-requests-2.32.5/lib/python3.13/site-packages/requests/sessions.py&quot;, line 703, in send
machine # [   35.856462] litellm[811]:     r = adapter.send(request, **kwargs)
machine # [   35.860267] litellm[811]:   File &quot;/nix/store/g5lnw7k6ygfjwlcsfh5lqd9p4424y44z-python3.13-requests-2.32.5/lib/python3.13/site-packages/requests/adapters.py&quot;, line 677, in send
machine # [   35.865897] litellm[811]:     raise ConnectionError(e, request=request)
machine # [   35.868458] litellm[811]: requests.exceptions.ConnectionError: HTTPSConnectionPool(host=&#x27;openaipublic.blob.core.windows.net&#x27;, port=443): Max retries exceeded with url: /encodings/cl100k_base.tiktoken (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;openaipublic.blob.core.windows.net&#x27;, port=443): Failed to resolve &#x27;openaipublic.blob.core.windows.net&#x27; ([Errno -2] Name or service not known)&quot;))
machine # [   36.812305] systemd[1]: litellm.service: Main process exited, code=exited, status=1/FAILURE
machine # [   36.821962] systemd[1]: litellm.service: Failed with result &#x27;exit-code&#x27;.
machine # [   36.828805] systemd[1]: litellm.service: Consumed 8.752s CPU time over 25.357s wall clock time, 304.5M memory peak.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 3, in &lt;module&gt;
!!!     machine.wait_for_open_port(8080)
!!!
!!! RequestedAssertionFailed: action timed out after 900.85 seconds (timeout=900)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.litellm
