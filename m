From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: do not skip passing test
Date: Fri, 29 Aug 2025 05:28:00 +0000
Message-ID: <435424.c3235769621@nixpkgs.nixlore.dev>
In-Reply-To: <435424@nixpkgs.nixlore.dev>
References: <435424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435424#issuecomment-3235769621
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI the patch doesn't apply for Node 20:

```
nodejs> applying patch /nix/store/57n0csr7hpdd0y91ljxpiwlfw7fsx3kl-use-correct-env-in-tests.patch
nodejs> patching file test/parallel/test-child-process-default-options.js
nodejs> patching file test/parallel/test-child-process-env.js
nodejs> patching file test/parallel/test-child-process-exec-env.js
nodejs> applying patch /nix/store/5gbzkgi62fw5r1av6nzv5zscxpakigc2-499a5c345165f0d4a94b98d08f1ace7268781564.patch?full_index=1
nodejs> patching file test/parallel/test-setproctitle.js
nodejs> Hunk #1 FAILED at 4.
nodejs> Hunk #2 FAILED at 25.
nodejs> Hunk #3 succeeded at 51 (offset -2 lines).
nodejs> 2 out of 3 hunks FAILED -- saving rejects to file test/parallel/test-setproctitle.js.rej
```
