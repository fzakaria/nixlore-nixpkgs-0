From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o-unwrapped: 1.34.3 -> 1.35.0
Date: Fri, 09 Jan 2026 14:00:13 +0000
Message-ID: <473591.r3644045654@nixpkgs.nixlore.dev>
In-Reply-To: <473591@nixpkgs.nixlore.dev>
References: <473591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473591#pullrequestreview-3644045654
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No new failures.
The NixOS test passes on [hydra](https://hydra.nixos.org/build/318382420#tabs-summary), but rebuilding it locally fails:
```console
       > FAIL! -- 1 Passed | 1 Failed | 0 Pending | 111 Skipped
       > --- FAIL: TestCRISuite (0.07s)
       > FAIL
       >
       > !!! Traceback (most recent call last):
       > !!!   File "<string>", line 3, in <module>
       > !!!     crio.succeed(
       > !!!
       > !!! RequestedAssertionFailed: command `critest --ginkgo.focus='Runtime info' --runtime-endpoint)
```

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
